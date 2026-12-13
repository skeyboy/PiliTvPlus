import 'package:pili_tv_core/pili_tv_core.dart' show AppLocale, LocaleSettings;

/// Small bilingual table for the updater UI.
///
/// The app's slang catalogue is generated in `pili_tv_core`; adding these
/// keys there would mean regenerating three files for a package that is
/// intentionally self-contained. Locale is still taken from the core so the
/// dialog follows the language the rest of the app is using.
abstract final class UpdateStrings {
  static bool get _zh => LocaleSettings.currentLocale == AppLocale.zhCn;

  static String get title => _zh ? '发现新版本' : 'Update available';
  static String get checking => _zh ? '正在检查更新…' : 'Checking for updates…';
  static String get upToDate => _zh ? '已是最新版本' : 'You are up to date';
  static String get currentVersion => _zh ? '当前版本' : 'Current version';
  static String get latestVersion => _zh ? '最新版本' : 'Latest version';
  static String get packageType => _zh ? '安装包' : 'Package';
  static String get universal => _zh ? '通用' : 'Universal';
  static String get releaseNotes => _zh ? '更新日志' : 'Release notes';
  static String get noNotes => _zh ? '本次更新暂无说明。' : 'No release notes provided.';
  static String get noApk =>
      _zh ? '该版本未提供 APK，请前往发布页下载。' : 'No APK asset for this release. Open the release page.';
  static String get noCompatibleApk => _zh
      ? '该版本没有适用于本设备的安装包，请前往发布页选择对应架构。'
      : 'No APK matches this device. Open the release page and pick the right ABI.';
  static String get download => _zh ? '立即更新' : 'Download & update';
  static String get downloadAgain => _zh ? '重新下载' : 'Retry download';
  static String get later => _zh ? '稍后再说' : 'Later';
  static String get skip => _zh ? '忽略此版本' : 'Skip this version';
  static String get install => _zh ? '安装更新' : 'Install update';
  static String get openReleasePage => _zh ? '前往发布页' : 'Open release page';
  static String get cancel => _zh ? '取消下载' : 'Cancel download';
  static String get retry => _zh ? '重试' : 'Retry';
  static String get close => _zh ? '关闭' : 'Close';
  static String get downloading => _zh ? '正在下载…' : 'Downloading…';
  static String get preparing =>
      _zh ? '准备安装…' : 'Preparing to install…';
  static String get permissionTitle =>
      _zh ? '需要安装权限' : 'Install permission required';
  static String get permissionHint => _zh
      ? '请在系统设置中为「哔哩 TV」开启「安装未知应用」，然后返回本页点击安装。'
      : 'Allow this app to install unknown apps in system settings, then come back and tap Install.';
  static String get openSettings => _zh ? '打开设置' : 'Open settings';
  static String get settingsMissing =>
      _zh ? '未能打开系统设置，请手动进入应用设置。' : 'Could not open settings. Please open them manually.';
  static String get installFailed =>
      _zh ? '无法唤起安装程序，请检查安装权限。' : 'Could not start the installer. Check the install permission.';
  static String get downloadFailed =>
      _zh ? '下载失败，请检查网络后重试。' : 'Download failed. Check your connection and retry.';
  static String get checkFailed =>
      _zh ? '检查更新失败，请稍后重试。' : 'Could not check for updates. Try again later.';
  static String get sizeUnknown => _zh ? '大小未知' : 'Unknown size';

  static String progress(int percent, String received, String total) =>
      _zh ? '已下载 $percent%  $received / $total' : '$percent%  $received / $total';
}
