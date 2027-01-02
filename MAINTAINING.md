# 维护手册

## 版本与签名

- APK 的 `versionCode` **始终等于上游**，不要手动改；应用内更新靠它判断。
- 同一上游版本多次修 fork 时，用 `HGTV_REVISION=r2`（r3、r4…）构建：`versionName` 变成 `<上游版本>-r2`，发布 tag 用 `fork-<上游版本>-r2`。首次合入新上游仍用无后缀 tag `fork-<上游版本>`。
- 补丁包签名：`/root/.dsh/keystore/hgtv-fork.jks`，alias `hgtvfork`，RSA-4096，100 年；口令在 `~/.dsh/ACCOUNT.md`。
  证书 SHA-256：`FC81A3CC3EDCE3FC335840DF92E832F9BA3C9BE8758B00E38380B386BE6508BE`（hex 小写用于替换正版校验常量）。
- **换密钥会导致老用户不能覆盖升级**，仓库不存 `.jks` 与口令，换机从 `/sdcard/Download/DSH-Go/backups/` 恢复。

## 发版

```sh
python3 tools/sync_upstream.py --write     # 记录上游版本与钩子点
export HGTV_KS_PASS='…'
HGTV_REVISION=r2 bash scripts/build.sh      # 产物 dist/HGTV_<上游版本>-r2-fork.apk + patch-report.json
git commit -am "fix: 同步上游 <版本> 与 fork r2"
git tag fork-<版本>-r2 && git push --tags
gh release create fork-<版本>-r2 dist/HGTV_<版本>-r2-fork.apk --notes "…"
```

如果只是补丁逻辑改动、上游没变：改 `helper/Guard.java` → 重新生成 smali → 重新构建；版本号仍与上游一致，覆盖安装即可。

## 改 Guard 之后怎么更新 smali

`tools/guard-smali/…/Guard.smali` 是编译产物，生成方式：

```sh
. /root/.dsh/toolchain/env.sh
javac -source 8 -target 8 -cp "$ANDROID_JAR" -d build/guard/classes helper/com/abel/hgtv/fillfix/Guard.java
java -cp "$D8_JAR" com.android.tools.r8.D8 --release --min-api 19 --lib "$ANDROID_JAR" \
  --output build/guard/dex $(find build/guard/classes -name '*.class')
# 把 build/guard/dex/classes.dex 塞进一个空 APK，用 apktool d 反汇编，取出 smali 覆盖 tools/guard-smali/
```

`patch_apk.py` 会复制 `tools/guard-smali/com/abel/hgtv/fillfix/` 下的**所有** `.smali`；
Guard.java 里若以后新增匿名类，生成后要连同 `Guard$1.smali` 一起拷。

## 上游漂移

| 失败项 | 处理 |
| --- | --- |
| `frame_class` 缺失 | 上游换了播放器（media3 / 自绘 Surface）：重新定位画面尺寸计算点，改 `patch_apk.py` 的注入目标 |
| `frame_on_measure` / `setResizeMode` / `setAspectRatio` 缺失 | 方法改名或换版本：用 `apktool d` 看新 smali，调整注入签名 |
| `frame_int_field` 缺失 | 布局算法重构：确认 `resizeMode` 还存不存在，必要时改 Guard 的探测/改值方式 |
| 证书哈希替换数为 0 | 正版校验改写法：在 smali 里重新找证书常量（搜 64 位 hex），更新 `UPSTREAM_CERT` |
| `back_hidden_with_chrome_patched` 缺失 | 找不到播放页 `portraitTop` 的显隐分支：重新定位同时包含 `PhonePlayerActivity.t()`、`j0` 和 `"infoRow"` 的 `A0`，更新 `patch_player_back_button` 的定位条件 |
| 云端续播总是退回本机进度 | 账号接口反射定位失效：检查 `cloudFetch` 日志，确认 `c1.a.h(Context)` 返回的 `O0.s0` 和 `O0.h1.h(O0.s0)` 仍存在；旧的云端快照和本机会继续兜底。 |
| `speed_throttle_patched` 缺失 | 网速展示入口 `d1/c.a()` 改名或寄存器数变了：重新定位后，确保 2 秒缓存分支只在 `f10626e`（上次采样时间）有效且 `f10623b` 非空时走。 |
| `speed_refresh_visible_patched` 缺失 | 找不到 `T0/U.u1` 的周期刷新尾部：重新定位 `j0` 和 `LT0/L1;->A0`，确保控件可见时调用 `Guard.shouldRefreshPlayerInfo`，由它统一按两秒触发重绘。 |

注：1.4.2.2 起首页空响应由上游修复，本仓库不再对 `V5SignatureFailedException`、`T0/A0` 或 `model_path` 做补丁，
构建报告只应出现 `cert_literals_replaced`、`back_hidden_with_chrome_patched` 和对应文件。

改完跑 `python3 tools/sync_upstream.py --write` 和一次完整构建，装到测试机看 `logcat -s HGTVFillFix`。

## 排障

- 启动弹「非正版应用」：证书哈希没替换成功（看构建日志 `cert_literals_replaced` 应为 1）。
- 转屏没变化：`logcat -s HGTVFillFix` 应出现 `probe:` 与 `mode=…`；没有则注入没进 dex。
- 安装报签名冲突：设备不支持跨签名覆盖，先卸载官方包再装（会清本机记录）。
- 应用内更新下载了官方包但装不上：签名不同被系统拒绝，属预期；跟新版本请用本仓库构建的补丁包。
