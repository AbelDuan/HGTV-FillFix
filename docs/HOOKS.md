# 钩子点与时序

## 为什么选 `AspectRatioFrameLayout.onMeasure`

HGTV 的画面模式最终都落到 ExoPlayer：

- `k4`：`完整画面 / 等比铺满 / 拉伸铺满` 三个枚举
- `l0(k4)` → `j4.FIT / ZOOM / FILL`
- `m(j4)` → `0 / 4 / 3`（FIT / ZOOM / FILL）
- 手机走 `AbstractC0363s2.D(l3, mode)`，TV 直接 `playerView.setResizeMode(mode)`

这些调用点都在被 R8 混淆的应用代码里，每次发版都可能改名；`AspectRatioFrameLayout` 是库类，类名与公共方法名稳定，而且 `onMeasure` 是所有画面尺寸计算的唯一出口——转屏、换集、进全屏都会重新测量一次，不依赖应用在哪个时机重设模式。

## 常量（本版实测）

| 常量 | 值 |
| --- | --- |
| `RESIZE_MODE_FIT` | 0 |
| `RESIZE_MODE_FILL` | 3（拉伸铺满） |
| `RESIZE_MODE_ZOOM` | 4（等比铺满） |

## 注入的两行

```smali
# setResizeMode(I)V 开头
invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->record(Landroid/view/View;I)V

# onMeasure(II)V 开头
invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->apply(Landroid/view/View;)V
```

只改字段值、不调 `setResizeMode()`：后者内部 `requestLayout()`，在测量过程中来回切会不停触发重排。

## 字段探测

R8 会改私有字段名（1.4.1.8 里 `resizeMode` 叫 `d`，`aspectRatio` 叫 `c`）。`Guard` 首次调用时：

1. 反射 `getResizeMode()` 拿当前值；
2. 找值等于它的唯一 `int` 字段作为 `resizeMode`（getter 不存在时退化为「类里只有一个 int 字段」）；
3. 找唯一的 `float` 字段作为 `aspectRatio`；
4. 找不到就放弃修改并打日志，绝不猜。

所以上游就算换 ExoPlayer 小版本、字段重排，只要类结构还在，补丁依旧生效。

## 证书常量

`N0/c`（混淆名每个版本可能不同）里写着正版证书 SHA-256：

```
27da90725c2bcec6c334096ee438877b480875dfaa1339b5dbedc5fd9fcee019
```

构建时替换成补丁包证书哈希。校验只针对「自身签名」，所以补丁包通过；应用内下载的官方 APK 由系统安装器判断签名，不在这个常量里。

## 更新检查

`r1/e` 里 `cmp-long` + `if-lez` 的比较：只有远端 `versionCode > 已安装 versionCode` 才提示更新。补丁包版本号与上游一致，因此不会误报；上游发新版后会正常提示（安装官方包会覆盖补丁，跟新版本请用本仓库的包）。

## 首页加载（1.4.2.2 起）

上游 1.4.2.2 已修复「直连模型返回空响应时未回落批量接口」：实现里把直连空响应的
`empty; fallback single` 改成 `empty; fallback batch`，改用 `model_batch` 接口取流。
本仓库不再修改 `V5SignatureFailedException` 的异常表，也不在 `T0/A0` 的失败分支注入自动重试。

## 播放页返回按钮（1.4.2.9 起修复）

竖屏播放页的左上角返回按钮位于 `PhonePlayerActivity.portraitTop`（字段 `C`）。
刷新信息的 `A0` 方法在算出 `v3`（标题 / 剧集 / 时钟 / 网速信息是否显示）后，用它同时控制
信息行 `K`、`portraitTop`（`t()`）和 `N` 的可见性。开启任一显示项时，控制条隐藏后
`v3` 仍保持 true，导致 `portraitTop` 中的返回按钮继续显示。

补丁只在 `t()` 的 `setVisibility` 分支前插入
`iget-boolean v2, p0, PhonePlayerActivity;->j0:Z`，并把分支条件改为测试 `v2`，
让 `portraitTop` 与控制条 `j0` 同步显隐。注入报告字段：
`back_hidden_with_chrome_patched`。
