import 'package:pili_tv_core/pili_tv_core.dart';

/// Player-specific copy. Kept local so the shared slang catalog does not have
/// to grow for a module that only this package renders.
class TvPlayerLabels {
  const TvPlayerLabels(this.zh);

  factory TvPlayerLabels.ofLocale() =>
      TvPlayerLabels(LocaleSettings.currentLocale == AppLocale.zhCn);

  final bool zh;

  String get play => zh ? '播放' : 'Play';
  String get pause => zh ? '暂停' : 'Pause';
  String get speed => zh ? '倍速' : 'Speed';
  String get quality => zh ? '画质' : 'Quality';
  String get danmakuOn => zh ? '弹幕已开启' : 'Danmaku on';
  String get danmakuOff => zh ? '弹幕已关闭' : 'Danmaku off';
  String get seekBackHint => zh ? '快退 10 秒' : 'Back 10s';
  String get seekForwardHint => zh ? '快进 10 秒' : 'Forward 10s';
  String get fullscreen => zh ? '全屏' : 'Fullscreen';
  String get exitFullscreen => zh ? '退出全屏' : 'Exit fullscreen';
  String get loading => zh ? '正在加载视频…' : 'Loading video…';
  String get failed => zh ? '该视频暂时无法播放' : 'This video cannot be played';
  String get retry => zh ? '重试' : 'Retry';
  String get back => zh ? '返回' : 'Back';
  String get episodes => zh ? '选集' : 'Episodes';
}
