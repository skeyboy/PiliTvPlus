# 更新日志

本文件遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/) 的组织方式，按「新增 / 优化 / Bug 修复」分类。
GitHub Release 的正文由 `.github/scripts/release_notes.py` 从本文件对应版本段落自动生成，并附上按同类规则归组的提交明细。

## 0.1.1

### 新增
- 版本更新模块：启动时静默检查 GitHub Releases，发现新版本后在 TV 弹窗中展示版本号与更新说明。
- APK 下载支持进度显示、取消与失败重试；下载文件保存在应用私有目录，不需要存储权限。
- Android 8+ 安装未知应用权限引导：检测授权状态并直达系统设置页。
- GitHub Actions：推送 `v*` 标签自动构建并发布带 APK 的 Release；支持通过 Secrets 注入正式签名密钥。

### 优化
- 应用版本升至 `0.1.1+2`，发布包命名统一为 `PiliTvPlus-v<版本>.apk`。
- 更新检查按 6 小时节流，离线或接口失败不影响启动；支持忽略指定版本。

### Bug 修复
- 发布构建不再依赖本地调试密钥文件：未提供签名密钥时回退到 debug 签名，避免 CI 构建直接失败。

## 0.1.0

### 新增
- PiliTvPlus TV 客户端首个版本：分区首页、视频详情与播放、扫码登录与个人中心。

### 优化
- 模块化 workspace 架构，UI 采用 TV 远程焦点适配的侧栏 + 内容区布局。

### Bug 修复
- 修复无 Cookie 时视频详情接口返回 412 的问题。
