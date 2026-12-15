# 12 · auto_route 分层路由架构（侧栏 / 首页 Tab / 详情）

本文记录当前落地的路由结构、状态边界与修改方式。目标是把「侧栏切换」「首页四个 Tab」「视频详情内部页面」统一到 auto_route 的父子路由语义里，避免用 widget 索引或手写栈模拟导航。

## 1. 路由树

```text
AppRouter (RootStackRouter)                         ← L0 根栈
├─ /                    TvShellRoute (initial)      ← L1 侧栏常驻
│  └─ AutoTabsRouter in TvShellPage
│     ├─ home           TvHomeRoute (initial)       ← L2 首页壳（选择条）
│     │  └─ AutoTabsRouter in TvHomeSection
│     │     ├─ ''       TvHomeRecommendRoute (initial)  → /home
│     │     ├─ popular  TvHomePopularRoute              → /home/popular
│     │     ├─ ranking  TvHomeRankingRoute              → /home/ranking
│     │     └─ bangumi  TvHomeBangumiRoute              → /home/bangumi
│     ├─ category/:rid  TvCategoryFeedRoute
│     └─ mine           TvMineRoute
├─ /video/:bvid         TvDetailRoute               ← L0 全屏详情（侧栏不挂载）
│  └─ AutoRouter in TvDetailPage
│     ├─ ''             TvDetailOverviewRoute (initial)
│     │  └─ AutoTabsRouter（右侧双栏）
│     │     ├─ comments TvDetailCommentsRoute (initial)
│     │     └─ related  TvDetailRelatedRoute
│     ├─ episodes       TvDetailEpisodesRoute
│     └─ fullscreen     TvDetailFullscreenRoute
└─ /coming-soon         PlaceholderRoute
```

关键点：

- **侧栏与右侧内容**：`TvShellPage` 用 `AutoTabsRouter` 托管内容区。侧栏项与 `routes` 由同一份 `List<CategorySection>` 生成，`selectedIndex` 直接取 `TabsRouter.activeIndex`，点击侧栏调用 `setActiveIndex(index)`。不再由页面自己维护选中索引或 `replaceAll`。
- **侧栏首帧同步**：内置分区常量为 `builtInCategorySections`（`pili_tv_data`）。`TvShellPage` 在 `categorySectionsProvider` 尚未返回时先用它渲染侧栏与路由，provider 解析出同一列表后 `_sectionKey` 不变，不会二次换 key 或重建 `AutoTabsRouter`。
- **侧栏防抖切换**：焦点在侧栏项上停留 110ms 后才调用 `setActiveIndex`（`SidebarSwitchDebouncer`）；按住方向键扫过多个条目只挂载最后停留的目标页，确认键（OK）立即切换并把焦点送入新页。
- **首页四个 Tab**：`TvHomeSection` 是首页壳，只负责选择条和 `AutoTabsRouter`；四个 feed 是它的 child routes。推荐 tab 用空路径 `''`，所以 `/home` 就是推荐页。
- **详情**：保持根栈全屏路由，侧栏不会出现在详情页旁边。详情页内部仍是嵌套路由；右侧评论/相关是 `TvDetailOverviewRoute` 的 child routes，剧集与全屏是 `TvDetailRoute` 的 child routes。

## 2. 导航语义与返回行为

| 场景 | 操作 | 结果 |
|---|---|---|
| 侧栏切换 | 焦点停留 110ms 后 `tabsRouter.setActiveIndex(index)`；OK 立即切换 | 内容区切到对应 route；侧栏高亮同源；扫过中间项不触发挂载 |
| 首页 Tab 切换 | `TabsRouter.setActiveIndex(index)`（选择条 focus 即触发） | 切到对应 feed route；已在栈中的 tab 保持状态 |
| 首页/分区打开视频 | `context.router.root.push(TvDetailRoute(bvid: ...))` | 全屏详情压入根栈；底层 shell 保留 |
| 详情页关闭 | `context.router.root.maybePop()` | 回到进入前的 shell 目标；首页仍停在原 Tab |
| 相关推荐打开另一个视频 | 同样 `root.push(TvDetailRoute(...))` | 新详情压在旧详情之上；逐层返回 |
| 详情页内 section | 使用当前作用域 `context.router.push/pop` | 只在详情自己的嵌套栈内切换 |

遥控器返回由 `TvBackDispatcher` 统一分发。`TvDetailHost.handleBack()` 先消费详情页内部播放历史，历史为空时再让路由 pop。

## 3. 加载与状态边界

- 两处 `AutoTabsRouter` 都显式 `lazyLoad: true`：
  - 侧栏只在首次访问时构建目标页；焦点扫过中间项只做防抖预览，不预建页面；
  - 首页四个 feed 首次只构建当前 tab，访问过的 tab 留在 indexed stack 中。
- 侧栏切换用 `SidebarSwitchDebouncer`（110ms）合并连续焦点移动：只有真正停留的目标会 `setActiveIndex`，避免每个途经路由都被 `preload` 构建一遍造成闪烁；`onActivate` 走 `activate()` 立即切换，并在下一帧再找新页的首个可聚焦节点（页面懒建时同步查找会落回旧页）。
- 侧栏与首页/分区选择条的滚动揭示统一走 `revealInScrollable`（`pili_tv_focus`）：只有条目真正超出视口边距时才滚动，且只滚最小距离；已可见的条目绝不触发滚动。`TvFocusable` 的默认 `revealOnFocus` 在这两处关闭，避免它与宿主各起一个不同对齐的滚动动画互相拉扯（侧栏/标签条抖动的直接原因）。
- 侧栏项在焦点移动时只更新焦点环；选中高亮、背景清理、路由切换都在防抖窗口结束时一次完成，不会在途经条目上反复重排。
- 分区页在子分类仍在加载时先渲染只有“全部”的 `TvChoiceRail` 占位，保持标签条高度，子分类到达时网格不会整体下移；feed 的空闲态（`page == 0`）按加载态显示，首访不再闪一帧空占位再切网格。
- 内置分区列表 `builtInCategorySections` 让首帧就有完整侧栏与路由，启动时 `categorySectionsProvider` 返回同一列表不触发 `_tabsKey` 更换，首页不重挂载。
- 每个 feed 使用 `homeFeedProvider(tab)` / `categoryFeedProvider(rid)`，都是 `keepAlive`。切回旧 tab 不重发第一页请求；初始加载只在 provider 为空且没有错误时触发，错误态等待用户按 Retry。
- 首页 `onExitUp` 通过 `TvHomeRailScope` 找到外层选择条的 controller，把焦点送回当前 tab，不依赖页面索引。
- 在线分区列表可能收缩或重排：`_resolveSections()` 先用 `destinationAt()` 把旧的 `activeIndex` 翻译成身份（home / category rid / mine），再按新列表用 `indexFor()` 算出目标索引。rid 列表 fingerprint 变化时换掉 `AutoTabsRouter` 的 GlobalKey，并把目标索引作为 `homeIndex` 传入；被删除的分区回首页，仍存在的 rid 保持选中。
- 详情页的 `TvPlaybackController` 创建在 `TvDetailPage` state，位于嵌套路由之上；overview / episodes / fullscreen 切换只重挂载视图，不重启播放器。切后台暂停播放， resume 由用户主动操作。

## 4. 代码落点

| 文件 | 职责 |
|---|---|
| `apps/tv/lib/app.dart` | `AppRouter` 根表；`TvShellPage` 与侧栏 destinations；`PlaceholderPage` |
| `apps/tv/lib/src/section_pages.dart` | 分区、我的等 shell 内容页 |
| `apps/tv/lib/src/shell_destination.dart` | 侧栏目标身份与索引互转（`destinationAt` / `indexFor` / `sectionKeyOf`） |
| `apps/tv/lib/src/shell_switch.dart` | 侧栏焦点切换防抖（`SidebarSwitchDebouncer`） |
| `apps/tv/test/shell_switch_test.dart` | 防抖合并 / 停留触发 / 确认立即切换的纯逻辑回归测试 |
| `apps/tv/test/shell_destination_test.dart` | R14 身份映射的纯逻辑回归测试 |
| `packages/pili_tv_home/lib/src/home_routes.dart` | 导出 `homeRoutes`，声明首页壳 + 四个子路由 |
| `packages/pili_tv_home/lib/src/tv_home_section.dart` | 首页壳（选择条 + `AutoTabsRouter`）、feed 页、`TvHomeRailScope` |
| `packages/pili_tv_home/lib/src/home_tab_pages.dart` | 四个无参 route 壳，把 `FeedTab` 传给 `TvHomeFeedPage` |
| `packages/pili_tv_detail/lib/src/detail_routes.dart` | `detailRoutes`：详情根路由 + 内部子路由 |
| `packages/pili_tv_detail/lib/src/tv_detail_page.dart` | 详情宿主 state、右侧 `AutoTabsRouter`、播放/历史 |
| `packages/pili_tv_detail/lib/src/tv_detail_sections.dart` | overview / comments / related / episodes / fullscreen 薄壳 |

生成的 `.gr.dart` 不要手改，由 build_runner 维护。

## 5. 后续修改指引

**新增首页 Tab**

1. 在 `FeedTab` 增加枚举值，并补 `home_feed_provider` 的数据映射。
2. 在 `tv_home_section.dart` 的 `_tabs` 和 `_tabLabels()` 加对应项。
3. 在 `home_tab_pages.dart` 增加无参 `@RoutePage()` 壳。
4. 在 `home_routes.dart` 的 `children` 增加 `AutoRoute`，并加入 `TvHomeSection` 的 `routes` 列表。
5. 重新生成路由代码。

**新增侧栏目标**

1. 数据源在 `categorySectionsProvider`；需要在线/离线合并时保持 rid 去重。
2. 在 `app.dart` 的 `_destinations()` 与 `_sections()` 同步增加 route 与展示项。
3. 在 `AppRouter` 的 shell `children` 增加对应 route；图标映射在 `_categoryIcons()`。
4. 重新生成路由代码。

**新增详情页 section**

1. 在 `tv_detail_sections.dart` 增加 `@RoutePage()` 薄壳。
2. 在 `detail_routes.dart` 的 `children` 声明路径与初始态。
3. 如需宿主数据，扩展 `TvDetailHost`，让 section 只渲染、不持有播放器。
4. section 内跳转用 scoped `context.router`；打开另一个视频用 `root.push`。

**重新生成**

```bash
cd apps/tv && fvm dart run build_runner build
cd packages/pili_tv_home && fvm dart run build_runner build
cd packages/pili_tv_detail && fvm dart run build_runner build
```

在工作区根目录直接跑 build_runner 可能显示 `wrote 0 outputs`；builder 是按包 `auto_apply: dependents` 生效的，改哪个包就在哪个包目录生成。若缓存异常，先执行 `fvm dart run build_runner clean`。

## 6. 本轮验证

- `fvm flutter analyze`：No issues found。
- `fvm flutter test apps/tv/test packages/pili_tv_platform/test packages/pili_tv_player/test packages/pili_tv_account/test`：23 个测试全部通过（含 R14 身份映射 6 项）。
- 路由生成文件已更新：根表移除旧的 `TvHomeFeedRoute`；首页包新增 `TvHomeRecommendRoute` / `TvHomePopularRoute` / `TvHomeRankingRoute` / `TvHomeBangumiRoute`。

尚未做 TV 真机/模拟器回归；遥控器焦点与返回链路按第 7 节清单逐项验证。

## 7. 遥控器回归清单

前置条件：设备安装最新 APK，网络可用，启动后焦点应落在侧栏首页项。按编号顺序执行，逐项记录通过/失败。

| # | 场景 | 遥控器操作 | 通过标准 |
|---|---|---|---|
| R1 | 冷启动默认态 | 启动 App | 侧栏“首页”高亮；首页推荐 Tab 选中；只请求推荐第一页 |
| R2 | 侧栏切换 | 侧栏上下移动焦点，再按确认 | 焦点在条目停留 110ms 后切换右侧内容且高亮同步（快速扫过中间项不逐个加载）；确认键立即切换并把焦点送入内容区 |
| R3 | 首页四 Tab 切换 | 首页选择条左右移动/确认 | 推荐→热门→排行→番剧依次切换；首次访问才加载对应 feed |
| R4 | Tab 状态保留 | 热门翻到第二页 → 切排行 → 切回热门 | 分页和滚动位置保留；无第一页重新加载闪烁 |
| R5 | Up 键回路 | 在任一 feed 列表按 Up | 焦点回到当前 Tab 选择条；再按 Right 回到列表 |
| R6 | 首页进入详情 | 任一 Tab 选中卡片按确认 | 进入全屏详情，侧栏不挂载；无黑屏/播放器重启 |
| R7 | 详情返回首页 | 在详情按返回键 | 回到进入前的首页 Tab 和原位置；无第一页重新加载 |
| R8 | 详情右栏 Tab | 在右栏“评论 / 相关推荐”间左右切换 | 切换即时生效；左右边界回到 rail / 内容区；切回无闪烁 |
| R9 | 相关推荐连续跳转 | 相关推荐页选中卡片按确认 | 新详情压入根栈；播放器切到新视频并自动播放；上一个视频已暂停 |
| R10 | 详情内播放历史 | A → B → C 连续打开后按返回键 | 先回到上一个视频并保留进度；历史耗尽后才离开详情页 |
| R11 | 分区进入详情 | 侧栏切到在线分区 → 打开卡片 → 返回 | 回到同一分区和原分页状态 |
| R12 | 全屏播放 | 详情页进入全屏，再按返回键 | 全屏 section 在本页栈内 pop；焦点回到行内播放器；播放不从头重启 |
| R13 | 播放生命周期 | 详情页按 Home 键，再切回 App | 切后台暂停播放；切回不会自动恢复声音 |
| R14 | 在线分区收缩/重排 | 在线分区列表变短或重排时停留在靠后分区 | 不崩溃；被删 rid 回首页，仍存在的 rid 保持选中；高亮与内容一致 |

当前 UI 缺口：`TvDetailEpisodesRoute` 已声明，但还没有入口按钮/选择项，R 清单中暂不安排剧集页回归；补入口后再加入。

## 8. R14 修复说明

`AutoTabsRouter` 在 routes 变化时调用 `replaceAll(routes, previousIndex)`，而 `TabsRouter.replaceAll()` 只按 `route.name` 在新表里找同名页；所有分区页都叫 `TvCategoryFeedRoute`，所以旧实现在列表收缩/重排后可能把活动页落到错误的分区。

现在改为按身份映射：

1. `destinationAt(index, sections)`：把当前索引翻译成 `home` / `category(rid)` / `mine`。
2. `indexFor(destination, sections)`：把身份映射回新列表的索引；rid 被移除时回首页。
3. `_resolveSections()`：rid fingerprint 变化时更新身份、替换 `AutoTabsRouter` key，并把新索引作为 `homeIndex` 交给新的 tab router。
4. 所有侧栏切换先调用 `_noteActive(index)`，再 `setActiveIndex(index)`，保证身份始终最新。

代价：分区列表变化时 tab router 会重建，offstage 页的 widget/scroll 状态会重置；`keepAlive` provider 的分页数据不丢。分区列表一般只在启动时刷新一次，这个取舍是可接受的。启动阶段首帧已用 `builtInCategorySections` 填满列表，`_resolveSections()` 仅在旧列表非空且 rid 指纹变化时才换 key，因此冷启动不会再因为 provider 首次返回而重建首页。
