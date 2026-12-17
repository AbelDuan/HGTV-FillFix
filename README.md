# HGTV 铺满修正（HGTV-FillFix）

给 HGTV 的「等比铺满 / 拉伸铺满」加一条方向约束：**只有视频方向和屏幕方向一致时才铺满，不一致时回到完整画面（保持原始比例）**，避免竖屏短剧在横屏被拉扁、横屏画面在竖屏被拉长。

| 视频 | 屏幕 | 结果 |
| --- | --- | --- |
| 竖屏 9:16 | 竖屏 | 按你选的模式铺满 |
| 竖屏 9:16 | 横屏 | 完整画面 + 黑边 |
| 横屏 16:9 | 横屏 | 按你选的模式铺满 |
| 横屏 16:9 | 竖屏 | 完整画面 + 黑边 |
| 完整画面 / 比例未知 | 任意 | 不变 |

## 为什么是「改官方 APK」而不是 LSPosed 模块

HGTV 只发布 APK，没有公开源码，想做成「装一个 App 就生效」只能是二进制补丁。关键点：

- 版本号保持上游原样（`versionName` / `versionCode` 不改），所以应用内「检查更新」仍会把上游新版本当成更新；
- 内置的正版校验是**写死的证书 SHA-256**（`27da9072…`），补丁包用自己的签名，所以流水线会把这一处常量换成补丁包证书哈希——否则启动就弹「非正版应用」；
- 补丁只动两处：给 ExoPlayer 的 `AspectRatioFrameLayout` 插一个方向守卫，以及替换上面那一个字符串。

签名用固定的 fork 密钥（`hgtv-fork.jks`），以后每个版本都能覆盖安装，数据不丢。

> 与官方包签名不同：从官方包切到本补丁包需要设备支持「跨签名覆盖」（本机有核心破解），否则要先卸载官方包（会清本机记录）。之后补丁包之间的升级都正常覆盖。

## 它改了什么

`AspectRatioFrameLayout` 是 ExoPlayer 计算画面尺寸的唯一出口，补丁在它的两个方法各插一行 smali：

| 位置 | 注入 |
| --- | --- |
| `setResizeMode(int)` | `Guard.record(view, mode)` 记住用户选的模式 |
| `onMeasure(int,int)` | `Guard.apply(view)`：模式是 FILL/ZOOM 且方向不一致时，把本次测量的模式改成 FIT |

`Guard` 是新增的小类（`com.abel.hgtv.fillfix.Guard`），运行时探测被 R8 改名的私有字段（本版 `d` / `c`），不依赖固定字段名。细节见 [docs/HOOKS.md](docs/HOOKS.md)。

### 首页推荐加载修复（1.4.2 起）

1.4.2 起上游官方 App 也会出现首页推荐「加载失败，点此重试」：解析流地址的
`/novel/player/video_model/v1/`（X-Argus v5 签名）在**部分主机**上返回 HTTP 200 空 body（`V5SignatureFailedException`），
而负责轮询主机的 `O0/Z2.h` 和 `AbstractC0221m0.p` 遇到这个异常会直接放弃，不再尝试其它主机。
补丁做了三处加固（都在 `tools/patch_apk.py`，按 smali 特征字符串定位，不写死混淆类名）：

- **V5 按普通 IO 失败回退**：把 `Z2.h` 各 try 块的 `V5SignatureFailedException` 处理器改成同区间的 `IOException` 处理器（9 处）；
  并去掉 `p()` 里「遇 V5 立即重抛」的分支，让它继续轮询下一主机/路径；
- **首页加载自动重试**：失败分支（`T0/A0`）在显示重试提示前，调用同一条恢复入口 `S0.m(JIZ)`，
  按 1.5 s / 3.5 s / 7 s / 12 s 最多重试 4 次（同一索引 45 s 窗口计数），并把异常链打到 `HGTVFillFix` 日志；
- **Guard 新增方法**：`allowFeedRetry` / `scheduleFeedRetry` / `logFeedError` / `feedStageNote`（纯诊断，不影响画面几何）。

## 安装

```sh
adb install -r HGTV_1.4.1.8-fork.apk
# 或手机上直接点开安装
```

装好后打开 App，把画面模式切到「等比铺满」或「拉伸铺满」，转屏验证；日志：

```sh
adb logcat -s HGTVFillFix
# probe: int=d float=c ...
# mode=4 ratio=0.5625 screenLandscape=true -> resizeMode=0
```

## 构建

本机离线（aarch64 proot，无需 Gradle）：

```sh
export HGTV_KS_PASS='…'            # 见 ~/.dsh/ACCOUNT.md
bash scripts/build.sh              # 自动下载最新官方 APK → dist/HGTV_<版本>-fork.apk
bash scripts/build.sh path/to.apk  # 用指定官方 APK
```

流程（`tools/patch_apk.py`）：apktool 反编译 → 注入 `Guard.smali` → 两处 invoke → 替换证书哈希 → 回编译 → zipalign → apksigner 签名 → 校验版本号未变、签名是 fork 证书。

## 上游更新后怎么合

```sh
python3 tools/sync_upstream.py --write   # 下载最新 APK、校验 sha256、检查钩子点、更新 upstream.lock.json
bash scripts/build.sh                    # 直接出对应新版本的补丁包
```

- 上游只改业务代码：`sync` 通过，直接 `build`，新补丁包版本号自动跟随上游（例如 1.4.1.9 / 114），应用内更新也能看到上游版本。
- 上游换了 ExoPlayer / 改了布局算法：`sync` 退出 1，`checks` 里指出失效项（类/方法/字段），按 [MAINTAINING.md](MAINTAINING.md) 调整 `tools/guard-smali` 与注入点后重跑。
- GitHub Actions 每天跑一次 `upstream-sync`，把兼容性结果提交到 `upstream.lock.json`。

当前已验证：**1.4.2（versionCode 115）**；补丁包签名证书 SHA-256 `fc81a3cc…08be`。

## 目录

```
helper/                    Guard.java 源码（改逻辑改这里）
tools/guard-smali/         由 Guard.java 生成的 smali（注入用）
tools/patch_apk.py         反编译 / 注入 / 回编译 / 签名 / 校验
tools/hookcheck.py         DEX 静态检查（钩子点是否还在）
tools/sync_upstream.py     上游 Release 检查 + 下载 + 锁文件
scripts/build.sh           一条龙构建
docs/HOOKS.md              钩子点、常量与时序
MAINTAINING.md             发版、签名、漂移处理
upstream.lock.json         已验证的上游版本与钩子点快照
```

## 边界

- 只处理「等比铺满 / 拉伸铺满」；「完整画面」不碰。
- 方向取 `Configuration.orientation`，未定义时比较屏幕宽高；TV 恒为横屏，所以竖屏视频在 TV 上会显示为完整画面（规则的字面结果）。
- 宽高比 0 / NaN 不干预。

## 许可

上游 HGTV 自 2026-12-14 起采用 MIT 许可（见上游仓库 `LICENSE`，版权归 pan8664716）。
本仓库的补丁脚本与 Guard 代码同样以 MIT 发布；补丁产出的 APK 是对官方 APK 的修改版，分发时请保留上游许可证与版权声明。
