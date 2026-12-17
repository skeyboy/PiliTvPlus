import 'package:pili_tv_core/pili_tv_core.dart';

/// Copy that the shared slang catalog does not cover (yet).
///
/// Kept locale-aware instead of touching core translations: the account flow is
/// the only consumer, and the wording is deliberately short for a 10-foot UI.
class AuthLabels {
  const AuthLabels({required this.zh});

  /// Chinese unless the app is running in English — one place decides, so the
  /// callers cannot pass the flag the wrong way round (they did: a Chinese TV
  /// used to show "Favourites" next to "未登录").
  factory AuthLabels.current() =>
      AuthLabels(zh: LocaleSettings.currentLocale != AppLocale.en);

  final bool zh;

  String get account => zh ? '我的账号' : 'My account';
  String get loginTitle => zh ? '扫码登录' : 'Scan to sign in';
  String get loginHint =>
      zh ? '使用「哔哩哔哩」手机客户端扫描二维码' : 'Scan the code with the Bilibili app';
  String get waiting => zh ? '等待扫码' : 'Waiting for your scan';
  String get scanned => zh ? '已扫码，请在手机上确认' : 'Scanned — confirm on your phone';
  String get expired => zh ? '二维码已失效，请刷新' : 'QR code expired — refresh it';
  String get expiredShort => zh ? '已失效' : 'Expired';
  String get failed => zh ? '登录失败，请重试' : 'Sign-in failed — try again';
  String get refresh => zh ? '刷新二维码' : 'Refresh QR code';
  String get back => zh ? '返回' : 'Back';
  String get cancel => zh ? '取消' : 'Cancel';
  String get signOut => zh ? '退出登录' : 'Sign out';
  String get tapToLogin => zh ? '点击登录' : 'Sign in';
  String get following => zh ? '关注' : 'Following';
  String get follower => zh ? '粉丝' : 'Fans';
  String get experience => zh ? '经验' : 'Experience';
  String get coins => zh ? '硬币' : 'Coins';
  String get vip => zh ? '大会员' : 'VIP';

  /// Annual VIP recolours the nickname in PiliPlus; hard-core members get a
  /// separate marker next to the level badge.
  String get seniorVip => zh ? '硬核会员' : 'Senior VIP';
  String get refreshStats => zh ? '刷新' : 'Refresh';
  String get refreshList => zh ? '刷新列表' : 'Refresh list';
  String get favorites => zh ? '我的收藏' : 'Favourites';
  String get favoritesHint => zh ? '收藏夹与视频' : 'Folders and videos';
  String get watchLater => zh ? '稍后再看' : 'Watch later';
  String get watchLaterHint => zh ? '稍后再看列表' : 'Your watch-later list';
  // Mirrors PiliPlus' MineTabType.label verbatim (观看记录 / Watch history).
  String get history => zh ? '观看记录' : 'Watch history';
  String get historyHint => zh ? '最近观看的视频' : 'Recently watched videos';
  String get subscriptions => zh ? '我的订阅' : 'Subscriptions';
  String get subscriptionsHint =>
      zh ? '关注的 UP 主与番剧' : 'Creators and shows you follow';
  String get subscriptionUnavailable =>
      zh ? '订阅数据暂未接入' : 'Subscriptions are not available yet';
  String get subscriptionUnavailableHint =>
      zh ? '当前版本暂不支持查看订阅列表' : 'This build cannot show the subscription list';
  String get libraryLoginHint => zh ? '登录后查看' : 'Sign in to see your list';
  String get noFolders => zh ? '还没有收藏夹' : 'No folders yet';
  String get videos => zh ? '个视频' : 'videos';
  String get backToFolders => zh ? '返回收藏夹' : 'Folders';
  String get uid => zh ? 'UID' : 'UID';

  // Settings / privacy / cache copy migrated from PiliPlus' Mine header actions.
  String get privacyTitle => zh ? '无痕模式' : 'Incognito mode';
  String get privacyHint => zh
      ? '本次运行不携带账号 Cookie，不读取观看记录、收藏和稍后再看'
      : 'Guest requests for this run; no history, favourites or watch-later';
  String get privacyOn => zh ? '已开启' : 'On';
  String get privacyOff => zh ? '已关闭' : 'Off';
  String get privacyLibraryHint =>
      zh ? '无痕模式下不加载账号记录' : 'Account lists are hidden in incognito mode';
  String get disablePrivacy => zh ? '关闭无痕模式' : 'Turn off incognito';
  String get cacheTitle => zh ? '缓存管理' : 'Cache management';
  String get cacheHint => zh
      ? '缓存首页、分区、详情和评论数据，用于离线快速打开；不下载视频'
      : 'Stores feeds, details and comments for offline use; no video downloads';
  String get cacheEmpty => zh ? '暂无缓存' : 'No cached data';
  String get clearCache => zh ? '清空缓存' : 'Clear cache';
  String get cacheClear => zh ? '清空缓存' : 'Clear cache';
  String get cacheClearing => zh ? '正在清空…' : 'Clearing…';
  String get cacheFeedPages => zh ? ' Feed 页' : ' feed pages';
  String get cacheVideos => zh ? '视频卡片' : 'video cards';
  String get cacheDetails => zh ? '详情' : 'details';
  String get cacheComments => zh ? '评论页' : 'comment pages';
  String get cacheJson => zh ? '其他条目' : 'other entries';
  String get switchAccount => zh ? '切换账号' : 'Switch account';
  String get switchAccountHint =>
      zh ? '退出当前账号后重新扫码登录' : 'Sign out, then scan a new QR code';
  String get switchAccountConfirm => zh ? '确认切换账号？' : 'Switch accounts?';
  String get switchAccountConfirmHint =>
      zh ? '当前账号会退出，取消则保持登录' : 'The current account will be signed out';
  String get confirm => zh ? '确认' : 'Confirm';

  /// Shown when an action needs an account and the user cancelled the prompt.
  String get signInRequired => zh ? '该操作需要登录' : 'Sign in to use this';
}
