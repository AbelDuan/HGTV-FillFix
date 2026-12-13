#!/usr/bin/env python3
"""静态检查 HGTV APK 里本模块依赖的钩子点是否还在。

只读 classes.dex（不执行任何应用代码），输出 JSON，退出码：
  0 = 兼容（钩子点齐全）
  1 = 不兼容（上游改了 ExoPlayer / 混淆变了）
  2 = 输入问题（APK 打不开、没有 classes.dex）
"""
from __future__ import annotations

import hashlib
import json
import struct
import sys
import zipfile

FRAME_CLASS = "Lcom/google/android/exoplayer2/ui/AspectRatioFrameLayout;"
PLAYER_VIEW_CLASS = "Lcom/google/android/exoplayer2/ui/PlayerView;"


class Dex:
    def __init__(self, data: bytes):
        if len(data) < 0x70 or data[:4] != b"dex\n":
            raise ValueError("不是有效的 dex 文件")
        self.d = data
        fields = struct.unpack_from("<12I", data, 0x38)
        (
            self.string_ids_size, self.string_ids_off,
            self.type_ids_size, self.type_ids_off,
            self.proto_ids_size, self.proto_ids_off,
            self.field_ids_size, self.field_ids_off,
            self.method_ids_size, self.method_ids_off,
            self.class_defs_size, self.class_defs_off,
        ) = fields
        self._str_cache: dict[int, str] = {}

    def u16(self, off: int) -> int:
        return struct.unpack_from("<H", self.d, off)[0]

    def u32(self, off: int) -> int:
        return struct.unpack_from("<I", self.d, off)[0]

    def uleb(self, off: int) -> tuple[int, int]:
        result = 0
        shift = 0
        while True:
            b = self.d[off]
            off += 1
            result |= (b & 0x7F) << shift
            if not b & 0x80:
                return result, off
            shift += 7

    def string(self, idx: int) -> str:
        cached = self._str_cache.get(idx)
        if cached is not None:
            return cached
        off = self.u32(self.string_ids_off + idx * 4)
        length, p = self.uleb(off)
        s = self.d[p:p + length].decode("utf-8", "replace")
        self._str_cache[idx] = s
        return s

    def type_name(self, idx: int) -> str:
        return self.string(self.u32(self.type_ids_off + idx * 4))

    def proto(self, idx: int) -> tuple[str, list[str]]:
        off = self.proto_ids_off + idx * 12
        ret_idx = self.u32(off + 4)
        params_off = self.u32(off + 8)
        args: list[str] = []
        if params_off:
            n = self.u32(params_off)
            for i in range(n):
                args.append(self.type_name(self.u16(params_off + 4 + i * 2)))
        return self.type_name(ret_idx), args

    def method(self, idx: int) -> tuple[str, str, str]:
        off = self.method_ids_off + idx * 8
        cls_idx = self.u16(off)
        proto_idx = self.u16(off + 2)
        name_idx = self.u32(off + 4)
        ret, args = self.proto(proto_idx)
        desc = "(" + "".join(args) + ")" + ret
        return self.type_name(cls_idx), self.string(name_idx), desc

    def field(self, idx: int) -> tuple[str, str, str]:
        off = self.field_ids_off + idx * 8
        cls_idx = self.u16(off)
        type_idx = self.u16(off + 2)
        name_idx = self.u32(off + 4)
        return self.type_name(cls_idx), self.string(name_idx), self.type_name(type_idx)

    def find_class(self, descriptor: str) -> dict | None:
        for i in range(self.class_defs_size):
            base = self.class_defs_off + i * 32
            class_idx = self.u32(base)
            if self.type_name(class_idx) != descriptor:
                continue
            return {
                "class_idx": class_idx,
                "class_data_off": self.u32(base + 24),
            }
        return None

    def class_members(self, class_data_off: int) -> tuple[list[dict], list[dict]]:
        if not class_data_off:
            return [], []
        p = class_data_off
        sizes = []
        for _ in range(4):
            v, p = self.uleb(p)
            sizes.append(v)
        static_fields, instance_fields, direct_methods, virtual_methods = sizes

        fields: list[dict] = []
        for count, scope in ((static_fields, "static"), (instance_fields, "instance")):
            fidx = 0  # 每个列表的 diff 都从 0 开始
            for _ in range(count):
                diff, p = self.uleb(p)
                access, p = self.uleb(p)
                fidx += diff
                owner, name, typ = self.field(fidx)
                fields.append({"scope": scope, "name": name, "type": typ,
                               "access": access, "owner": owner})

        methods: list[dict] = []
        for count, kind in ((direct_methods, "direct"), (virtual_methods, "virtual")):
            midx = 0  # 同上，direct / virtual 各自从 0 起算
            for _ in range(count):
                diff, p = self.uleb(p)
                access, p = self.uleb(p)
                _code, p = self.uleb(p)
                midx += diff
                owner, name, desc = self.method(midx)
                methods.append({"kind": kind, "name": name, "desc": desc,
                                "access": access, "owner": owner})
        return fields, methods


def load_dex(apk_path: str) -> tuple[Dex, str]:
    with zipfile.ZipFile(apk_path) as z:
        data = z.read("classes.dex")
    return Dex(data), hashlib.sha256(data).hexdigest()


def class_report(dex: Dex, descriptor: str) -> dict:
    item = dex.find_class(descriptor)
    if item is None:
        return {"found": False, "methods": [], "fields": []}
    fields, methods = dex.class_members(item["class_data_off"])
    return {"found": True, "methods": methods, "fields": fields}


def check(apk_path: str) -> dict:
    dex, dex_sha = load_dex(apk_path)
    frame = class_report(dex, FRAME_CLASS)
    player = class_report(dex, PLAYER_VIEW_CLASS)

    def has(cls: dict, name: str, desc: str) -> bool:
        return any(m["name"] == name and m["desc"] == desc for m in cls["methods"])

    int_fields = [f for f in frame["fields"]
                  if f["type"] == "I" and f["scope"] == "instance"]
    float_fields = [f for f in frame["fields"]
                    if f["type"] == "F" and f["scope"] == "instance"]

    checks = [
        ("frame_class", frame["found"],
         "AspectRatioFrameLayout 类存在" if frame["found"] else "找不到 AspectRatioFrameLayout 类"),
        ("frame_on_measure", has(frame, "onMeasure", "(II)V"),
         "onMeasure(II)V 存在" if has(frame, "onMeasure", "(II)V") else "onMeasure(II)V 缺失或被改名"),
        ("frame_set_resize_mode", has(frame, "setResizeMode", "(I)V"),
         "setResizeMode(I)V 存在" if has(frame, "setResizeMode", "(I)V") else "setResizeMode(I)V 缺失"),
        ("frame_set_aspect_ratio", has(frame, "setAspectRatio", "(F)V"),
         "setAspectRatio(F)V 存在" if has(frame, "setAspectRatio", "(F)V") else "setAspectRatio(F)V 缺失"),
        ("frame_int_field", len(int_fields) >= 1,
         f"实例 int 字段 {[f['name'] for f in int_fields]}" if int_fields else "没有实例 int 字段，resizeMode 无法定位"),
        ("player_view_set_resize_mode", has(player, "setResizeMode", "(I)V"),
         "PlayerView.setResizeMode(I)V 存在" if has(player, "setResizeMode", "(I)V") else "PlayerView.setResizeMode(I)V 缺失"),
    ]
    items = [{"id": cid, "ok": bool(ok), "detail": detail} for cid, ok, detail in checks]
    return {
        "apk": apk_path,
        "classes_dex_sha256": dex_sha,
        "frame": {
            "found": frame["found"],
            "methods": [f"{m['name']}{m['desc']}" for m in frame["methods"]],
            "int_fields": [f["name"] for f in int_fields],
            "float_fields": [f["name"] for f in float_fields],
        },
        "checks": items,
        "compatible": all(i["ok"] for i in items),
    }


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print("用法: hookcheck.py <apk>", file=sys.stderr)
        return 2
    try:
        report = check(argv[1])
    except Exception as exc:  # 输入问题统一走退出码 2
        print(json.dumps({"compatible": False, "error": f"{type(exc).__name__}: {exc}"},
                         ensure_ascii=False), file=sys.stderr)
        return 2
    print(json.dumps(report, ensure_ascii=False, indent=2))
    return 0 if report["compatible"] else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
