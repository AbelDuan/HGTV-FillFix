# 维护手册

## 版本与签名

- APK 的 `versionName` / `versionCode` **始终等于上游**，不要手动改；应用内更新靠它判断。
- 补丁包签名：`/root/.dsh/keystore/hgtv-fork.jks`，alias `hgtvfork`，RSA-4096，100 年；口令在 `~/.dsh/ACCOUNT.md`。
  证书 SHA-256：`FC81A3CC3EDCE3FC335840DF92E832F9BA3C9BE8758B00E38380B386BE6508BE`（hex 小写用于替换正版校验常量）。
- **换密钥会导致老用户不能覆盖升级**，仓库不存 `.jks` 与口令，换机从 `/sdcard/Download/DSH-Go/backups/` 恢复。

## 发版

```sh
python3 tools/sync_upstream.py --write     # 记录上游版本与钩子点
export HGTV_KS_PASS='…'
bash scripts/build.sh                      # 产物 dist/HGTV_<上游版本>-fork.apk + patch-report.json
git commit -am "build: 跟进上游 <版本>"
git tag fork-<版本> && git push --tags
gh release create fork-<版本> dist/HGTV_<版本>-fork.apk --notes "…"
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

注：1.4.2.2 起首页空响应由上游修复，本仓库不再对 `V5SignatureFailedException`、`T0/A0` 或 `model_path` 做补丁，
构建报告只应出现 `cert_literals_replaced`、`back_hidden_with_chrome_patched` 和对应文件。

改完跑 `python3 tools/sync_upstream.py --write` 和一次完整构建，装到测试机看 `logcat -s HGTVFillFix`。

## 排障

- 启动弹「非正版应用」：证书哈希没替换成功（看构建日志 `cert_literals_replaced` 应为 1）。
- 转屏没变化：`logcat -s HGTVFillFix` 应出现 `probe:` 与 `mode=…`；没有则注入没进 dex。
- 安装报签名冲突：设备不支持跨签名覆盖，先卸载官方包再装（会清本机记录）。
- 应用内更新下载了官方包但装不上：签名不同被系统拒绝，属预期；跟新版本请用本仓库构建的补丁包。
