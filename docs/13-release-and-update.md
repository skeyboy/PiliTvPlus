# 13. 发布流程与版本更新

## 发布（GitHub Actions）

- 推送 `v*` 标签（例如 `v0.1.2`）触发 `.github/workflows/release.yml`：检出完整历史 → Java 17 / Flutter 3.47.5 → `flutter pub get` → `flutter build apk --release --split-per-abi --target-platform android-arm,android-arm64` → 生成发布说明 → 上传 Release 与构建产物。
- 手动触发（workflow_dispatch）只构建并上传 Artifact，不会创建 Release，方便在打标签前验证包体。
- 发布说明由 `.github/scripts/release_notes.py` 生成：优先取 `CHANGELOG.md` 中对应版本的「新增 / 优化 / Bug 修复」段落，再按 Conventional Commits 前缀把上一次标签之后的提交归入这三类（其余进「其他」）。
- APK 按 ABI 命名：`PiliTvPlus-v<版本>-armeabi-v7a.apk`（32 位）与 `PiliTvPlus-v<版本>-arm64-v8a.apk`（64 位）。早期含 `universal` 的资产仍作为兜底。

### ABI 拆分与体积

- TV 盒子同时存在 32 位（`armeabi-v7a`）与 64 位（`arm64-v8a`）设备，通用包会把两套 native 库（含 libmpv）都打进去。`--split-per-abi` 让每个包只保留一套，单包体积明显下降。
- 构建只产出这两个 ABI，不再生成 x86 包；Release 同时上传两个 APK，设备按自身 ABI 下载对应包。
- 体积记录（本地 release 构建）：v0.1.1 通用包 98.0MB；v0.1.2 拆分后 `armeabi-v7a` 29.9MB、`arm64-v8a` 33.0MB，约为通用包的 1/3。

### 签名

- 默认沿用项目原有行为：`android/app/build.gradle.kts` 在没有 `android/key.properties` 时使用 debug 签名。CI 未配置密钥时产物签名与本地 `flutter build apk --release` 一致，应用内更新才能覆盖安装。
- 正式发布需在仓库 Secrets 中配置 `ANDROID_KEYSTORE_BASE64`（keystore 文件 base64）、`ANDROID_KEYSTORE_PASSWORD`、`ANDROID_KEY_ALIAS`、`ANDROID_KEY_PASSWORD`。工作流会生成 `android/key.properties` 与 `android/upload.jks`（两者均已被 gitignore）。
- 注意：更换签名密钥后，已安装旧签名的设备无法通过应用内更新覆盖安装，只能手动卸载后重装。这也是密钥必须长期稳定保存的原因。

### 日常 CI

`.github/workflows/ci.yml` 在推送 `main` 或 PR 时执行 `flutter analyze` 与所有包/应用的测试。

## 应用内更新

模块：`packages/pili_tv_update`，仅导出 `UpdateController` / `UpdateState` / `TvRelease` / `TvApkAsset` / `showUpdateDialog` / `AppVersion`。

1. **检查**：`TvShellPage.initState` 触发 `checkOnStartup()`，6 小时节流；请求 `https://api.github.com/repos/skeyboy/PiliTvPlus/releases/latest`，解析最新非预发布版本并跳过已忽略的版本。网络失败静默处理，不影响首帧。
2. **比较**：`AppVersion` 只比较 `major.minor.patch`，忽略 `v` 前缀、`+buildNumber` 与 prerelease 后缀，避免重建版本号被误判为新版本。
3. **选包**：`MainActivity` 的 `pili_tv/update` 通道返回 `Build.SUPPORTED_ABIS` 首个值；`TvRelease.apkForAbi()` 先找精确 ABI，再找 `universal`，最后在只有一个 APK 时直接使用。若 Release 有多个分架构包但都不匹配（例如 x86 设备），返回 `null` 并提示前往发布页，绝不猜测架构。
4. **下载**：Dio 流式下载到 `getApplicationSupportDirectory()`（应用私有目录），文件名带 ABI 后缀，带进度、取消、大小校验；**不需要 WRITE_EXTERNAL_STORAGE**，也不在 Android 10+ 使用公共下载目录，因此不存在分区存储适配问题。临时文件以 `.part` 保存，校验通过后改为 `.apk`，避免把半成品交给安装器。
5. **安装权限**：Android 8+ 需要「安装未知应用」授权，该权限无法用运行时弹窗申请。`MainActivity` 通过 `pili_tv/update` 通道提供 `canInstallApk`、`openInstallSettings`，直达系统设置页；用户返回后点击安装。APK 由 `open_filex` 经其 FileProvider 交给系统安装器。
6. **交互**：TV 弹窗支持遥控器焦点，展示版本号与匹配的包类型（`armeabi-v7a` / `arm64-v8a`），提供更新 / 稍后 / 忽略此版本、下载进度、取消、权限引导与失败重试。自动检查在应用生命周期内只提示一次，关闭后不再重复弹出。
7. **更新日志展示**：Release 正文与 `CHANGELOG.md` 均为 Markdown，弹窗使用 `flutter_markdown` 渲染，兼容标题、有序/无序列表、粗体、行内代码与可点击链接，不会显示原始 `#`、`-` 等标记。

### GitHub API 限额

未认证请求为 60 次/小时/IP（按 6 小时节流已足够）。若需要更高限额，可在构建时传入
`--dart-define=PILI_GITHUB_TOKEN=<token>`；该值仅在客户端使用，不要提交到仓库。

## 本地验证

```bash
fvm flutter pub get
fvm flutter analyze
fvm flutter test $(find apps packages -type d -name test | sort)
cd apps/tv && fvm flutter build apk --release \
  --split-per-abi --target-platform android-arm,android-arm64
python3 .github/scripts/release_notes.py --version v0.1.2 --since HEAD~5
```

产物位于 `apps/tv/build/app/outputs/flutter-apk/`：
`app-armeabi-v7a-release.apk` 与 `app-arm64-v8a-release.apk`。

真机验证建议：
1. 在 32 位电视上安装 `app-armeabi-v7a-release.apk`，在 64 位设备上安装 `app-arm64-v8a-release.apk`（或先装旧通用包）。
2. 打新标签发布 → 启动应用确认弹窗显示匹配的包类型 → 下载 → 首次安装提示权限 → 开设置授权 → 返回安装 → 确认新版本号。
3. 断网/接口失败时启动不受影响；忽略版本后 6 小时内不再自动提示。
