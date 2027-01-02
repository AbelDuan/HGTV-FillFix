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

- `versionCode` 保持上游原样，所以应用内「检查更新」仍会把上游新版本当成更新；同一上游版本重新打包时可用 `HGTV_REVISION=r2` 在 `versionName` 后加 `-r2` 区分正式补丁版本；
- 内置的正版校验是**写死的证书 SHA-256**（`27da9072…`），补丁包用自己的签名，所以流水线会把这一处常量换成补丁包证书哈希——否则启动就弹「非正版应用」；
- 补丁改三处：给 ExoPlayer 的 `AspectRatioFrameLayout` 插一个方向守卫、替换上面那一个字符串，
  以及让竖屏播放页左上角的返回按钮跟随控制条显隐。

签名用固定的 fork 密钥（`hgtv-fork.jks`），以后每个版本都能覆盖安装，数据不丢。

> 与官方包签名不同：从官方包切到本补丁包需要设备支持「跨签名覆盖」（本机有核心破解），否则要先卸载官方包（会清本机记录）。之后补丁包之间的升级都正常覆盖。

## 它改了什么

`AspectRatioFrameLayout` 是 ExoPlayer 计算画面尺寸的唯一出口，补丁在它的两个方法各插一行 smali：

| 位置 | 注入 |
| --- | --- |
| `setResizeMode(int)` | `Guard.record(view, mode)` 记住用户选的模式 |
| `onMeasure(int,int)` | `Guard.apply(view)`：模式是 FILL/ZOOM 且方向不一致时，把本次测量的模式改成 FIT |

`Guard` 是新增的小类（`com.abel.hgtv.fillfix.Guard`），运行时探测被 R8 改名的私有字段（本版 `d` / `c`），不依赖固定字段名。细节见 [docs/HOOKS.md](docs/HOOKS.md)。

### 播放页返回按钮显隐（1.4.2.9 起修复）

1.4.2.2 起播放页左上角新增了返回按钮，竖屏时放在 `PhonePlayerActivity.portraitTop` 里。
刷新标题 / 网速等信息的逻辑用同一个 `v3`（信息行是否该显示）决定 `portraitTop` 的可见性；
开启「剧名 / 剧集 / 网速 / 时间」任一显示项后，`v3` 在控制条隐藏时仍可能为 true，
导致视频画面隐藏信息后左上角返回按钮还留在屏幕上。

补丁只改 `portraitTop` 的显隐条件，让它直接跟随 `j0`（控制条是否可见）；
信息文字自身的逻辑不动。构建报告 `patch-report.json` 的
`back_hidden_with_chrome_patched` 应为 1。

### 1.4.3.1 界面适配

- 播放页始终全屏，状态栏和导航栏都不显示；应用自己的剧名、剧集、网速、时间等信息仍在，点击屏幕只切换这些控件。
- 顶部信息栏不再额外下移，首次打开和隐藏后重新唤出的位置一致；左右/底部只平移控制条避让缺口，不改视频测量，因此显示/隐藏控件不会让视频跳动。
- 首页推荐视频流与播放器一致：状态栏透明覆盖视频，视频背景铺满；顶部「推荐/漫剧/AI剧/真人」标签栏单独下移避让系统栏。切到「我的/历史」等普通页面时恢复正常整页避让。
- 竖屏及上下分屏时不再重复叠加状态栏高度：`X0.j0` 顶栏在竖屏本来就带状态栏 top padding，Guard 只在横屏补顶部 inset；因此首页、我的、设置页在竖屏/分屏下不会出现顶部大块空白。
- 底部弹幕行数按钮改为单行自适应宽度，修复 `弹幕 5 行` 被截断换行。
- 设置 → 播放交互 末尾新增「启动时继续上次播放」，默认开启；关闭后冷启动只进主页，不再自动跳回上次剧集。开启时先拉取在线账号历史，以线上返回的最后一条观看记录为准（即使其时间戳比本机旧）；接口失败/超时才使用应用保存的云端历史快照，未登录才使用本机进度。
- 控件显示期间，顶部信息栏和网速一起按 **2 秒**刷新一次：它们共用同一个节拍，网速不会单独更新或停住。

构建报告中的 `chrome_ui_patched`、`danmaku_chip_width_patched`、`non_player_status_bar_patched`、`resume_setting_patched`、`speed_throttle_patched`、`speed_refresh_visible_patched` 应均为 1。

### 首页推荐加载

1.4.2 曾出现首页推荐「加载失败，点此重试」：直连模型返回空响应时没有回落批量接口。
**上游 1.4.2.2 已修复该问题**（空响应改为回落到 `model_batch`）。
本仓库同步 1.4.2.2 后**不再携带自己的 V5 异常改写和首页自动重试补丁**，只保留方向守卫与证书哈希替换；
真机验证上游修复可正常加载并播放推荐流。

## 安装

```sh
adb install -r HGTV_1.4.3-fork.apk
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

流程（`tools/patch_apk.py`）：apktool 反编译 → 注入 `Guard.smali` → 两处 invoke → 替换证书哈希 →
修正播放页返回按钮显隐 → 回编译 → zipalign → apksigner 签名 → 校验版本号未变、签名是 fork 证书。

## 上游更新后怎么合

```sh
python3 tools/sync_upstream.py --write   # 下载最新 APK、校验 sha256、检查钩子点、更新 upstream.lock.json
bash scripts/build.sh                    # 直接出对应新版本的补丁包
```

- 上游只改业务代码：`sync` 通过，直接 `build`，新补丁包版本号自动跟随上游（例如 1.4.1.9 / 114），应用内更新也能看到上游版本。
- 上游换了 ExoPlayer / 改了布局算法：`sync` 退出 1，`checks` 里指出失效项（类/方法/字段），按 [MAINTAINING.md](MAINTAINING.md) 调整 `tools/guard-smali` 与注入点后重跑。
- GitHub Actions 每天跑一次 `upstream-sync`，把兼容性结果提交到 `upstream.lock.json`。

当前已验证：**1.4.3.1-r2（versionCode 126）**；补丁包签名证书 SHA-256 `fc81a3cc…08be`。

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
