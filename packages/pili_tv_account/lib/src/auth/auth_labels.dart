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
  String get subscriptionsHint => zh ? '关注的 UP 主与番剧' : 'Creators and shows you follow';
  String get subscriptionUnavailable =>
      zh ? '订阅数据暂未接入' : 'Subscriptions are not available yet';
  String get subscriptionUnavailableHint =>
      zh ? '当前版本暂不支持查看订阅列表' : 'This build cannot show the subscription list';
  String get libraryLoginHint => zh ? '登录后查看' : 'Sign in to see your list';
  String get noFolders => zh ? '还没有收藏夹' : 'No folders yet';
  String get videos => zh ? '个视频' : 'videos';
  String get backToFolders => zh ? '返回收藏夹' : 'Folders';
  String get uid => zh ? 'UID' : 'UID';

  /// Shown when an action needs an account and the user cancelled the prompt.
  String get signInRequired => zh ? '该操作需要登录' : 'Sign in to use this';
}
