# 10 · 按 auto_route 官方模式重整导航结构

## 1. 官方模式（pub.dev/packages/auto_route，11.2.0 文档要点）

- **Navigating Between Screens**：`context.router` / `AutoRouter.of(context)` 取得**当前作用域** router；`router.push/replace/pop/maybePop` 操作当前栈；`router.root` 才是根栈；`router.parent<T>()` 取父栈。跨页面跳转应优先用当前作用域的 scoped router，只有明确要离开整页/打开独立页时才用 `root`。
- **Nested navigation**：父子关系用 `AutoRoute(children: [...])` 声明，父页面 `build()` 中放 `AutoRouter()` 作为 outlet。每条 router 管自己的 pages stack；push/pop 由 topmost router 先处理，处理不了再向上冒泡。默认子路由可用空路径 `''`。
- **Tab Navigation**：同组 tab 仍声明为同一个父路由的 `children`，但父页面使用 `AutoTabsRouter` / `AutoTabsScaffold`，通过 `tabsRouter.activeIndex` + `setActiveIndex(index)` 切换，能保留 offstage tab 状态；不要再用 `replaceAll` 自己伪造 tab。
- scoping 规则：`AutoRouter()` 在 widget tree 中插入新 scope；**父页面自身 build 中**的 `AutoRouter.of(context)` 仍是父/根 router；**子页面内部**的 `context.router` 才是内部 router。

## 2. 当前项目与本轮目标

当前 `apps/tv/lib/app.dart` 的根路由为 `/`(TvShellRoute) + `/video/:bvid`(详情根路由) + `/coming-soon`。Shell 里仍用 `_routerKey` + `replaceAll` 切首页/分区/我的，这属于「手写 tab」，与官方 `AutoTabsRouter` 模式不符。

目标：
1. `TvShellPage` 改用 `AutoTabsRouter` 管理 homepage / category/:rid / mine 三个（随在线分区扩展）tab，`onSelect` 用 `setActiveIndex(index)`，`onActivate` 同样切换并把焦点送入内容区；删除 `_routerKey`、`_navigate`、`replaceAll`。侧栏索引必须与 `tabsRouter.activeIndex` 同源。
2. `TvDetailPage` 保持为根路由（全屏、无侧栏），其内部 overview/episodes/related/fullscreen 继续用 `AutoRoute.children` + `AutoRouter()` 嵌套；子页内部跳转用 scoped `context.router`，打开**另一个**详情视频用 `context.router.root.push(...)`。
3. 首页顶部 4 个 tab（For You / Popular / Ranking / Anime）如果具备页面级从属关系，改成同一父路由下的 `children` + `AutoTabsRouter`，不要再用 `setState` 索引 + 手写切换；保持现有懒加载/分页 provider 不重复请求。
4. 其余有从属关系的页面（分区详情、账户子页如存在）同样遵循：父页 `AutoRoute(children:)`，父页 `AutoRouter()` outlet，子页用 scoped router。

## 3. 目录边界（避免与其他并行工作冲突）

本轮 Agent 独占写入：
- `apps/tv/lib/**`（重点是 `app.dart`、`src/section_pages.dart`）
- `packages/pili_tv_detail/lib/src/detail_routes.dart`、`packages/pili_tv_home/lib/src/**`（仅路由相关）

禁止写入：
- `packages/pili_tv_detail/lib/src/tv_detail_page.dart`（主 Agent 正在改布局与播放器接线）
- `packages/pili_tv_player/**`、`packages/pili_tv_data/**`
- 任何 `.gr.dart` 生成文件（主 Agent 统一 build_runner 生成）
- pubspec / pubspec.lock / iOS 生成物

## 4. 验收

- 不改播放器、不改评论/分区数据层、不改详情页内部布局。
- 生成路由表后 `flutter analyze` 零 issue；TV AVD 实测：侧栏切换稳定、详情页全屏无侧栏、详情页内部返回逐层、首页顶部 tab 切换正常。
