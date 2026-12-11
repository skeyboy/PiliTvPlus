# 09 · 视频详情页改版（放大播放器 / 右侧贯穿推荐 / 下方评论）

## 1. 需求与现状

需求（2026-12-11）：
1. 视频播放位置扩大；
2. 现有「下部相关推荐」移到右侧，并从页面顶部贯穿到底部；
3. 播放器下面放视频信息（简要），剩余下部放评论；滚动方向按实际情况决定。

现状（`packages/pili_tv_detail/lib/src/tv_detail_page.dart`，TV AVD 实测截图）：
- 播放器在左上 16:9 框，下面一行元数据 + 两行简介；
- 右侧是 UP/相关视频列（受 268px 下部推荐带挤压，只露出 1~2 项）；
- 下部是横向推荐 rail。
- 评论目前完全没有数据层：view 接口模型没有 aid，也没有评论 provider。

## 2. 新版布局（overview 子页）

```
TvDetailPage (外层，持有播放控制器/历史/断点，嵌套 AutoRouter)
└─ TvDetailOverviewPage
   ├─ 顶部：返回键 + 标题（保留）
   └─ Expanded Row
      ├─ 左列 Expanded（Column）
      │  ├─ 播放器：AspectRatio 16:9，占满左列宽度；移除下部 268px 推荐带后高度释放给播放器
      │  ├─ 视频信息：标题/UP/播放/弹幕/点赞/时长 + 1~2 行简介（简要，不抢高度）
      │  └─ 评论：Expanded + SingleChildScrollView(vertical)，评论卡片列表
      │     （20 条/页足够 TV 竖向浏览；当前只做首页，分页作为后续项披露）
      └─ 右列 SizedBox(width: min(460, 0.28*viewport))
         └─ 相关推荐：从顶部到底部的竖向列表，SectionHeader + TvFocusable(TvVideoCard)
```

取舍：
- 评论采用**垂直滚动**：TV 遥控器上下键天然对应评论流，横向滚动会和右列推荐、播放器控制条抢焦点。
- 右列推荐采用**垂直滚动且贯穿全高**：原下部 rail 的 20 条上限沿用，去掉 `_bottomBandHeight` 后不再有底部横带。
- 播放器"扩大"靠移除底部横带 + 右列收窄实现，不改 `TvVideoPlayer` 内部、不改 media_kit 链路。
- `episodes` / `related` / `fullscreen` 三个嵌套路由保留；右侧列表与 related 子页共用同一份数据筛选，不重复实现。

## 3. 数据依赖

- 新数据层由 `comments-data` 代理在 `packages/pili_tv_data/**` 实现：
  - `VideoDetailModel.aid`（view 接口 data.aid）
  - `commentsProvider(aid)` → `FutureProvider.family<CommentPage, int>`
  - `CommentPage(items, next, isEnd, total)`；`CommentItem(id, author, avatarUrl, content, likeCount, replyCount, createdAt)`
  - 真实接口 `GET /x/v2/reply/main?type=1&oid=<aid>&mode=3&next=0&ps=20`（已 curl 实测 code:0）
- UI 代理只读消费 provider；aid 为 0 时显示"暂无评论"，不请求接口。

## 4. UI 代理契约（等 detail-routes 代理完成后派发）

独占写入：`packages/pili_tv_detail/**`。禁止改其它目录、生成文件、pubspec；禁止跑 build_runner / flutter 命令 / git commit。

必须做到：
1. 保留嵌套路由宿主与 `TvDetailRoute` 路径；在 overview 子页实现上述布局。
2. 播放器沿用外层宿主持有的 `TvPlaybackController`，切页面不重启播放。
3. 右列推荐从 `model.related` 取（排除当前 bvid），竖向、可滚动、可聚焦；点击仍 push 新 `TvDetailRoute`。
4. 评论用 `commentsProvider(model.aid)`，含 loading / empty / error 三态；每条显示头像、UP 名、正文、点赞数、时间。头像用 `TvNetworkImage(url, decodeWidth: 96)`（签名见 packages/pili_tv_ui/lib/src/widgets/network_image.dart）。
5. 遥控器焦点：播放器 → 评论 → 右列推荐；从右列按左键能回到左列，不卡死。保留返回键逐层 pop 语义。
6. 不重写播放器、不引入新依赖。

## 5. 验证门禁

- 统一 `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze` / `flutter test` / `cd apps/tv && flutter build apk --debug`
- TV AVD `PiliTv_TV_1080p`：安装 → 进详情 → 截图确认播放器变大、右列贯穿、评论出现；遥控器验证焦点与返回。
