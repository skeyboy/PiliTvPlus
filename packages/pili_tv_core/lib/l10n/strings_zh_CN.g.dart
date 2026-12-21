///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsZhCn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhCn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhCn,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-CN>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZhCn _root = this; // ignore: unused_field

	@override 
	TranslationsZhCn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhCn(meta: meta ?? this.$meta);

	// Translations
	@override String get appName => '哔哩 TV';
	@override late final _Translations$nav$zh_CN nav = _Translations$nav$zh_CN._(_root);
	@override late final _Translations$categories$zh_CN categories = _Translations$categories$zh_CN._(_root);
	@override late final _Translations$common$zh_CN common = _Translations$common$zh_CN._(_root);
	@override late final _Translations$home$zh_CN home = _Translations$home$zh_CN._(_root);
	@override late final _Translations$mine$zh_CN mine = _Translations$mine$zh_CN._(_root);
	@override late final _Translations$video$zh_CN video = _Translations$video$zh_CN._(_root);
	@override late final _Translations$placeholder$zh_CN placeholder = _Translations$placeholder$zh_CN._(_root);
	@override late final _Translations$comments$zh_CN comments = _Translations$comments$zh_CN._(_root);
}

// Path: nav
class _Translations$nav$zh_CN extends Translations$nav$en {
	_Translations$nav$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get home => '首页';
	@override String get categories => '分区';
	@override String get dynamic => '动态';
	@override String get profile => '我的';
	@override String get settings => '设置';
}

// Path: categories
class _Translations$categories$zh_CN extends Translations$categories$en {
	_Translations$categories$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get bangumi => '番剧';
	@override String get guochuang => '国创';
	@override String get animation => '动画';
	@override String get movie => '电影';
	@override String get tv => '电视剧';
	@override String get documentary => '纪录片';
	@override String get game => '游戏';
	@override String get knowledge => '知识';
	@override String get music => '音乐';
	@override String get life => '生活';
	@override String get dance => '舞蹈';
	@override String get tech => '科技';
	@override String get food => '美食';
	@override String get kichiku => '鬼畜';
	@override String get fashion => '时尚';
	@override String get news => '资讯';
	@override String get entertainment => '娱乐';
	@override String get film => '影视';
}

// Path: common
class _Translations$common$zh_CN extends Translations$common$en {
	_Translations$common$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get search => '搜索';
	@override String get loading => '加载中...';
	@override String get error => '加载失败';
	@override String get retry => '重试';
	@override String get more => '查看更多';
	@override String get end => '已经到底了';
	@override String get exitConfirmTitle => '退出应用？';
	@override String get exitConfirmMessage => '确定要退出哔哩 TV 吗？';
	@override String get exitBackHint => '再按一次返回键退出应用';
	@override String get exit => '退出';
	@override String get cancel => '取消';
}

// Path: home
class _Translations$home$zh_CN extends Translations$home$en {
	_Translations$home$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '为你推荐';
	@override late final _Translations$home$sections$zh_CN sections = _Translations$home$sections$zh_CN._(_root);
	@override late final _Translations$home$hero$zh_CN hero = _Translations$home$hero$zh_CN._(_root);
}

// Path: mine
class _Translations$mine$zh_CN extends Translations$mine$en {
	_Translations$mine$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '我的';
	@override String get guest => '未登录';
	@override String get login => '登录账号';
	@override String get loginHint => '登录后可同步收藏、历史与关注列表';
	@override String get dynamic => '动态';
	@override String get dynamicHint => '关注的 UP 主最新投稿';
	@override String get settings => '设置';
	@override String get settingsHint => '播放、画面与网络偏好';
}

// Path: video
class _Translations$video$zh_CN extends Translations$video$en {
	_Translations$video$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String views({required Object count}) => '${count} 次播放';
	@override String danmaku({required Object count}) => '${count} 条弹幕';
	@override String get unknownAuthor => '未知UP主';
}

// Path: placeholder
class _Translations$placeholder$zh_CN extends Translations$placeholder$en {
	_Translations$placeholder$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '敬请期待';
	@override String get description => '该模块为后续功能预留。';
}

// Path: comments
class _Translations$comments$zh_CN extends Translations$comments$en {
	_Translations$comments$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '评论';
	@override String get empty => '暂无评论';
	@override String get justNow => '刚刚';
	@override String minutesAgo({required Object count}) => '${count} 分钟前';
	@override String hoursAgo({required Object count}) => '${count} 小时前';
	@override String daysAgo({required Object count}) => '${count} 天前';
}

// Path: home.sections
class _Translations$home$sections$zh_CN extends Translations$home$sections$en {
	_Translations$home$sections$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get recommend => '推荐';
	@override String get popular => '热门';
	@override String get ranking => '排行';
	@override String get bangumi => '番剧';
}

// Path: home.hero
class _Translations$home$hero$zh_CN extends Translations$home$hero$en {
	_Translations$home$hero$zh_CN._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '发现精彩内容';
	@override String get subtitle => '为电视端精选的视频内容';
	@override String get play => '立即观看';
}

/// The flat map containing all translations for locale <zh-CN>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhCn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => '哔哩 TV',
			'nav.home' => '首页',
			'nav.categories' => '分区',
			'nav.dynamic' => '动态',
			'nav.profile' => '我的',
			'nav.settings' => '设置',
			'categories.bangumi' => '番剧',
			'categories.guochuang' => '国创',
			'categories.animation' => '动画',
			'categories.movie' => '电影',
			'categories.tv' => '电视剧',
			'categories.documentary' => '纪录片',
			'categories.game' => '游戏',
			'categories.knowledge' => '知识',
			'categories.music' => '音乐',
			'categories.life' => '生活',
			'categories.dance' => '舞蹈',
			'categories.tech' => '科技',
			'categories.food' => '美食',
			'categories.kichiku' => '鬼畜',
			'categories.fashion' => '时尚',
			'categories.news' => '资讯',
			'categories.entertainment' => '娱乐',
			'categories.film' => '影视',
			'common.search' => '搜索',
			'common.loading' => '加载中...',
			'common.error' => '加载失败',
			'common.retry' => '重试',
			'common.more' => '查看更多',
			'common.end' => '已经到底了',
			'common.exitConfirmTitle' => '退出应用？',
			'common.exitConfirmMessage' => '确定要退出哔哩 TV 吗？',
			'common.exitBackHint' => '再按一次返回键退出应用',
			'common.exit' => '退出',
			'common.cancel' => '取消',
			'home.title' => '为你推荐',
			'home.sections.recommend' => '推荐',
			'home.sections.popular' => '热门',
			'home.sections.ranking' => '排行',
			'home.sections.bangumi' => '番剧',
			'home.hero.title' => '发现精彩内容',
			'home.hero.subtitle' => '为电视端精选的视频内容',
			'home.hero.play' => '立即观看',
			'mine.title' => '我的',
			'mine.guest' => '未登录',
			'mine.login' => '登录账号',
			'mine.loginHint' => '登录后可同步收藏、历史与关注列表',
			'mine.dynamic' => '动态',
			'mine.dynamicHint' => '关注的 UP 主最新投稿',
			'mine.settings' => '设置',
			'mine.settingsHint' => '播放、画面与网络偏好',
			'video.views' => ({required Object count}) => '${count} 次播放',
			'video.danmaku' => ({required Object count}) => '${count} 条弹幕',
			'video.unknownAuthor' => '未知UP主',
			'placeholder.title' => '敬请期待',
			'placeholder.description' => '该模块为后续功能预留。',
			'comments.title' => '评论',
			'comments.empty' => '暂无评论',
			'comments.justNow' => '刚刚',
			'comments.minutesAgo' => ({required Object count}) => '${count} 分钟前',
			'comments.hoursAgo' => ({required Object count}) => '${count} 小时前',
			'comments.daysAgo' => ({required Object count}) => '${count} 天前',
			_ => null,
		};
	}
}
