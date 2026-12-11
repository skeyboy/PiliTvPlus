# 08 · 多重 auto_route 嵌套路由 + 在线分区 Sidebar

## 1. 现状（真实代码，2026-12-11）

| 层 | 代码位置 | 现状 |
|---|---|---|
| 根路由 | `apps/tv/lib/app.dart` `AppRouter` | `RootStackRouter`；`/` → `TvShellRoute`，另有 `/coming-soon`。同时把 `...homeRoutes`（`/home`）和 `...detailRoutes`（`/video/:bvid`）平铺在根层 |
| Shell | `apps/tv/lib/app.dart` `_TvShellPageState` + `packages/pili_tv_shell/lib/src/tv_shell.dart` | Shell 内容区是 `AutoRouter(key: _routerKey)`，子路由 `home` / `category/:rid` / `mine`；侧栏用 `replaceAll` 切换，焦点左右跨 pane 由 `TvShell` 管理 |
| 首页 | `packages/pili_tv_home/lib/src/tv_home_section.dart` | 顶部 4 个 tab 是 `setState` 索引，不是路由 |
| 详情 | `packages/pili_tv_detail/lib/src/tv_detail_page.dart` | 全屏页，播放器 + 右侧 UP 视频列 + 下部相关推荐 + 全屏浮层，全部在一个 State 内；`/video/:bvid` 挂在**根**路由，不在 Shell 内 |
| 侧栏数据 | `apps/tv/lib/app.dart` `_categories` | 8 个写死 rid + 图标；`categoryLabel()` 在 `apps/tv/lib/src/section_pages.dart` 按 rid switch 到翻译键 |

关键结论：**当前只有一层嵌套路由**（根 → Shell → 内容页），详情页在 Shell 之外；侧栏数据完全静态。

## 2. 目标路由树（多重嵌套）

```
AppRouter (RootStackRouter)                         ← L0
├─ /            TvShellRoute                        ← L1  (侧栏常驻)
│  └─ AutoRouter (TvShellPage.content)              ← L1 嵌套
│     ├─ home            TvHomeFeedRoute
│     ├─ category/:rid   TvCategoryFeedRoute
│     ├─ video/:bvid     TvDetailRoute              ← L2 (从根层移入 Shell)
│     │  └─ AutoRouter (TvDetailPage)               ← L2 嵌套
│     │     ├─ ''        TvDetailOverviewRoute  (播放器 + 右栏 + 下部推荐)
│     │     ├─ episodes  TvDetailEpisodesRoute (UP 剧集完整列表)
│     │     ├─ related   TvDetailRelatedRoute  (推荐完整列表)
│     │     └─ fullscreen TvDetailFullscreenRoute (全屏播放浮层)
│     └─ mine            TvMineRoute
└─ /coming-soon PlaceholderRoute                    ← 壳外占位
```

设计取舍：
- **page 方式而非 tab 方式**：TV 遥控器按分区切换时 `replaceAll` 替换内容页；详情页成为 Shell 子路由后侧栏不再消失，符合“右侧内容详情页”。
- **详情页内部再嵌一层**：顶部概览、剧集、推荐、全屏各自是路由，返回键沿 `pop()` 逐层回退，不再由一个 State 里 `setState` 管理全屏。
- `home` / `home_routes.dart` 里遗留的顶层 `/home` 不再被主路由引用（保留文件供模块独立测试）。
- 路由路径规范：Shell 子路由用**相对路径**（无前导 `/`），详情页内层也用相对路径；根层只保留 `/` 与 `/coming-soon`。

## 3. 侧栏在线加载 + 内置兜底

- 数据源：Repository 新增 `loadCategories()`，调用**匿名可访问且实际验证过**的在线接口，产出 `CategorySection(id, name, ...)`；解析失败/网络失败时回退内置 tid 列表（13/168/1/23/11/177/4/36 等）。
- Provider：`categorySectionsProvider`（`FutureProvider<List<CategorySection>>`）由 `pili_tv_data` 导出；`TvShellPage` 用 `ConsumerStatefulWidget` watch 它。
- 图标映射：在线返回的名称无法映射到 `IconData` 时，用内置 rid→图标表 + 通用 `Icons.video_collection_outlined` 兜底；未知分区走 `category/:rid` 路由并用在线名称作标题。
- **索引与路由必须同源**：`sections` 与 `_destinations` 必须由同一份 `List<CategorySection>` 生成，侧栏数量变化后 `TvShell.didUpdateWidget` 已能重建 FocusNode；`_selected` 越界要夹紧。
- 内置项与在线项合并策略：固定 `Home` 在首、`Mine` 在尾；中间分区完全由 provider 决定（在线优先，失败用内置），去重按 rid。

## 4. 并行代理契约（目录互不重叠）

| Agent | 独占写入目录 | 交付 |
|---|---|---|
| `sidebar-online` | `packages/pili_tv_data/**` | 在线分区 API + model + repository + `categorySectionsProvider`，从 `pili_tv_data.dart` 导出；**curl 实测**所用端点；内置兜底列表 |
| `shell-routing` | `apps/tv/lib/**` | `AppRouter` 把 `...detailRoutes` 移入 Shell children；`TvShellPage` 改 `ConsumerStatefulWidget` 消费 provider；侧栏/ destinations 同源；首页/我的保留 |
| `detail-routes` | `packages/pili_tv_detail/**` | `detailRoutes` 改为带 `children` 的嵌套路由，`TvDetailRoute` 路径保持 `video/:bvid`；新增 overview/episodes/related/fullscreen 四个 `@RoutePage` 壳，现有播放与列表逻辑复用；不重写播放器 |

共同约束：
1. **禁止运行 `build_runner` / 手写 `.gr.dart`**：生成文件由主代理在三方合并后统一执行一次生成。
2. 禁止修改上述目录之外的文件；尤其不要动 `pubspec.yaml`、`pubspec.lock`、iOS 生成物、播放器包。
3. 新增 `@RoutePage` 只需加注解；类名/构造参数在交付说明里列清，供主代理生成后接线。
4. 不提交 git。

## 5. 验证门禁（主代理合并后执行）

- `PUB_HOSTED_URL=https://pub.flutter-io.cn flutter pub get`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze` 零 issue
- `flutter test packages/pili_tv_platform/test packages/pili_tv_player/test`
- `cd apps/tv && flutter build apk --debug`
- TV AVD（`PiliTv_TV_1080p`, 1920×1080 Android TV 34）：安装 → 启动 → 遥控器验证侧栏切分区、右键进内容区、进详情页、详情页内部返回逐层退出。
