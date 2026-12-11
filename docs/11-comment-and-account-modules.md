# 11 · 评论模块与个人中心模块化

参考实现:`/Users/lee/Documents/GitHub/PiliPlus`(只读参照,不直接拷贝代码)。
目标:把评论、个人中心各拆成独立 package,详情页与 Mine 页复用同一套 UI/数据,
并按 PiliPlus 的授权/评论设计补齐能力。

## 1. 包结构

```
packages/
  pili_tv_comment/     ← 新增:评论展示模块(列表/状态/分页卡片)
  pili_tv_account/     ← 现有:个人中心 + 扫码授权登录(增强)
  pili_tv_data/        ← 数据层:评论、账号、统计 API 与模型
```

写作用边界(避免并发冲突):

| 范围 | 归属 |
|---|---|
| `packages/pili_tv_comment/**` | comment 实现 Agent |
| `packages/pili_tv_detail/lib/src/tv_detail_page.dart`(仅评论区) | comment 实现 Agent |
| `packages/pili_tv_account/**` | account 实现 Agent |
| `packages/pili_tv_data/**`(nav/stat 新增) | account 实现 Agent |
| `pubspec.yaml`(根 + apps/tv)、`.gr.dart` | 主 Agent 统一 |
| `packages/pili_tv_player/**` | 主 Agent(锁定) |

## 2. 评论模块(pili_tv_comment)

对外只暴露一个可复用组件,详情页不再内联评论 UI:

```dart
class TvCommentPanel extends ConsumerWidget {
  const TvCommentPanel({
    required this.aid,          // 0 = 离线/未知,直接渲染空态
    this.focusNode,             // 首条的焦点节点(rhythm 由宿主给)
    this.compact = false,       // 紧凑高度(详情页下方)
    super.key,
  });
}
```

要求:
- 数据复用 `pili_tv_data` 的 `commentsProvider(aid)`(`/x/v2/reply/main`)。
  已确认 `CommentItem`(id/author/avatarUrl/content/likeCount/replyCount/createdAt)、
  `CommentPage`(items/next/isEnd/total)足够首版展示;分页字段 `next` 保留待后续加载更多。
- 三态:loading / error(带重试)/ data;空态复用 `_buildState` 风格(图标 + 文案)。
- 卡片:头像、作者、时间、正文(最多 3 行)、点赞数;`TvFocusable` 包裹,首条挂 `focusNode`。
- 必须能在 56px~96px 的紧凑高度下不溢出(用 `FittedBox` 或滚动容器兜底)。
- 文案走 `Translations.of(context)`;无评论文案沿用 `暂无评论 / No comments yet`。

详情页改动:把 `_buildComments` / `_buildCommentItem` 替换为 `TvCommentPanel(aid: aid, focusNode: _commentsFocusNode, compact: true)`。

## 3. 个人中心模块(pili_tv_account 增强)

参照 PiliPlus `lib/pages/mine`(`UserInfoData` + `UserStat`)。

数据层新增(在 `pili_tv_data`):
- `NavData` 扩展字段:`money`(double)、`vipStatus`(int)、`following/follower` 不用 nav,
  走独立接口。
- 新 API:`@GET('/x/web-interface/nav/stat')` → `NavStatResponse`(`following/follower/dynamic_count`)。
- 新模型 `NavStat`,`UserStat` 语义:`following`(关注)、`follower`(粉丝)、`dynamicCount`(动态)。
- `AuthRepository` 增 `Future<NavStat?> loadStat()`(失败返回 null,不抛)。

UI(在 `pili_tv_account`):
- 头像 + 昵称 + 等级 + 硬币/经验;下排「动态 / 关注 / 粉丝」三个数字(来源 `NavStat`)。
- 未登录:头像位显示「点击登录」,确认键打开扫码面板(现有 `loginQrProvider` 已实现,
  保留 `/x/passport-login/web/qrcode/generate` + `poll` 轮询)。
- 登录后:可退出(`signOut`),退出后回落 guest。
- 焦点:所有可点击项 `TvFocusable`,焦点目标 ≥ 48px。

## 4. 验证门禁

```bash
# 1) codegen(新增模型/路由时)
cd packages/pili_tv_data && dart run build_runner build
# 2) 静态检查
cd apps/tv && flutter analyze
# 3) 单元测试
flutter test packages/pili_tv_platform/test packages/pili_tv_player/test
# 4) 真实构建(analyze 通过 ≠ 能编译)
cd apps/tv && flutter build apk --debug
# 5) TV 模拟器验证:详情页评论区、Mine 页个人信息/扫码面板、焦点可达
```

## 5. 已知约束

- TV 模拟器无法访问 `api.bilibili.com` 时详情会走 mock(`aid=0`),评论区为空态;
  这是网络环境问题,不是模块缺陷。真实账号数据需在可联网环境验证。
- 扫码登录轮询 2s/次,面板关闭即停定时器(现有实现已满足)。
