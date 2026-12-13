# 13. 发布流程与版本更新

## 发布（GitHub Actions）

- 推送 `v*` 标签（例如 `v0.1.1`）触发 `.github/workflows/release.yml`：检出完整历史 → Java 17 / Flutter 3.47.5 → `flutter pub get` → `flutter build apk --release` → 生成发布说明 → 上传 Release 与构建产物。
- 手动触发（workflow_dispatch）只构建并上传 Artifact，不会创建 Release，方便在打标签前验证包体。
- 发布说明由 `.github/scripts/release_notes.py` 生成：优先取 `CHANGELOG.md` 中对应版本的「新增 / 优化 / Bug 修复」段落，再按 Conventional Commits 前缀把上一次标签之后的提交归入这三类（其余进「其他」）。
- APK 统一命名为 `PiliTvPlus-v<版本>.apk`，更新器优先选择带有 `universal` 的 Release 资产。

### 签名

- 默认沿用项目原有行为：`android/app/build.gradle.kts` 在没有 `android/key.properties` 时使用 debug 签名。CI 未配置密钥时产物签名与本地 `flutter build apk --release` 一致，应用内更新才能覆盖安装。
- 正式发布需在仓库 Secrets 中配置 `ANDROID_KEYSTORE_BASE64`（keystore 文件 base64）、`ANDROID_KEYSTORE_PASSWORD`、`ANDROID_KEY_ALIAS`、`ANDROID_KEY_PASSWORD`。工作流会生成 `android/key.properties` 与 `android/upload.jks`（两者均已被 gitignore）。
- 注意：更换签名密钥后，已安装旧签名的设备无法通过应用内更新覆盖安装，只能手动卸载后重装。这也是密钥必须长期稳定保存的原因。

### 日常 CI

`.github/workflows/ci.yml` 在推送 `main` 或 PR 时执行 `flutter analyze` 与所有包/应用的测试。

## 应用内更新

模块：`packages/pili_tv_update`，仅导出 `UpdateController` / `UpdateState` / `showUpdateDialog` / `AppVersion`。

1. **检查**：`TvShellPage.initState` 触发 `checkOnStartup()`，6 小时节流；请求 `https://api.github.com/repos/skeyboy/PiliTvPlus/releases/latest`，解析最新非预发布版本并跳过已忽略的版本。网络失败静默处理，不影响首帧。
2. **比较**：`AppVersion` 只比较 `major.minor.patch`，忽略 `v` 前缀、`+buildNumber` 与 prerelease 后缀，避免重建版本号被误判为新版本。
3. **下载**：Dio 流式下载到 `getApplicationSupportDirectory()`（应用私有目录），带进度、取消、大小校验；**不需要 WRITE_EXTERNAL_STORAGE**，也不在 Android 10+ 使用公共下载目录，因此不存在分区存储适配问题。临时文件以 `.part` 保存，校验通过后改为 `.apk`，避免把半成品交给安装器。
4. **安装权限**：Android 8+ 需要「安装未知应用」授权，该权限无法用运行时弹窗申请。`MainActivity` 通过 `pili_tv/update` 通道提供 `canInstallApk`、`openInstallSettings`，直达系统设置页；用户返回后点击安装。APK 由 `open_filex` 经其 FileProvider 交给系统安装器。
5. **交互**：TV 弹窗支持遥控器焦点，提供更新 / 稍后 / 忽略此版本、下载进度、取消、权限引导与失败重试。自动检查在应用生命周期内只提示一次，关闭后不再重复弹出。
6. **更新日志展示**：Release 正文与 `CHANGELOG.md` 均为 Markdown，弹窗使用 `flutter_markdown` 渲染，兼容标题、有序/无序列表、粗体、行内代码与可点击链接，不会显示原始 `#`、`-` 等标记。

### GitHub API 限额

未认证请求为 60 次/小时/IP（按 6 小时节流已足够）。若需要更高限额，可在构建时传入
`--dart-define=PILI_GITHUB_TOKEN=<token>`；该值仅在客户端使用，不要提交到仓库。

## 本地验证

```bash
fvm flutter pub get
fvm flutter analyze
fvm flutter test $(find apps packages -type d -name test | sort)
cd apps/tv && fvm flutter build apk --release
python3 .github/scripts/release_notes.py --version v0.1.1 --since HEAD~5
```

真机验证建议：安装旧版本 → 打新标签发布 → 启动应用确认弹窗 → 下载 → 首次安装提示权限 → 开设置授权 → 返回安装 → 确认新版本号。
