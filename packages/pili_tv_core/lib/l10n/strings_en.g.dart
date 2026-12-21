///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Pili TV'
	String get appName => 'Pili TV';

	late final Translations$nav$en nav = Translations$nav$en.internal(_root);
	late final Translations$categories$en categories = Translations$categories$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$mine$en mine = Translations$mine$en.internal(_root);
	late final Translations$video$en video = Translations$video$en.internal(_root);
	late final Translations$placeholder$en placeholder = Translations$placeholder$en.internal(_root);
	late final Translations$comments$en comments = Translations$comments$en.internal(_root);
}

// Path: nav
class Translations$nav$en {
	Translations$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Categories'
	String get categories => 'Categories';

	/// en: 'Dynamic'
	String get dynamic => 'Dynamic';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: categories
class Translations$categories$en {
	Translations$categories$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Anime series'
	String get bangumi => 'Anime series';

	/// en: 'Chinese anime'
	String get guochuang => 'Chinese anime';

	/// en: 'Animation'
	String get animation => 'Animation';

	/// en: 'Movies'
	String get movie => 'Movies';

	/// en: 'TV shows'
	String get tv => 'TV shows';

	/// en: 'Documentary'
	String get documentary => 'Documentary';

	/// en: 'Gaming'
	String get game => 'Gaming';

	/// en: 'Knowledge'
	String get knowledge => 'Knowledge';

	/// en: 'Music'
	String get music => 'Music';

	/// en: 'Lifestyle'
	String get life => 'Lifestyle';

	/// en: 'Dance'
	String get dance => 'Dance';

	/// en: 'Tech'
	String get tech => 'Tech';

	/// en: 'Food'
	String get food => 'Food';

	/// en: 'Remix'
	String get kichiku => 'Remix';

	/// en: 'Fashion'
	String get fashion => 'Fashion';

	/// en: 'News'
	String get news => 'News';

	/// en: 'Entertainment'
	String get entertainment => 'Entertainment';

	/// en: 'Film & TV'
	String get film => 'Film & TV';
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Something went wrong'
	String get error => 'Something went wrong';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'See all'
	String get more => 'See all';

	/// en: 'You're all caught up'
	String get end => 'You\'re all caught up';

	/// en: 'Exit app?'
	String get exitConfirmTitle => 'Exit app?';

	/// en: 'Are you sure you want to quit Pili TV?'
	String get exitConfirmMessage => 'Are you sure you want to quit Pili TV?';

	/// en: 'Press Back again to exit'
	String get exitBackHint => 'Press Back again to exit';

	/// en: 'Exit'
	String get exit => 'Exit';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Recommended for you'
	String get title => 'Recommended for you';

	late final Translations$home$sections$en sections = Translations$home$sections$en.internal(_root);
	late final Translations$home$hero$en hero = Translations$home$hero$en.internal(_root);
}

// Path: mine
class Translations$mine$en {
	Translations$mine$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Not signed in'
	String get guest => 'Not signed in';

	/// en: 'Sign in'
	String get login => 'Sign in';

	/// en: 'Sign in to sync favourites, history and following'
	String get loginHint => 'Sign in to sync favourites, history and following';

	/// en: 'Dynamic'
	String get dynamic => 'Dynamic';

	/// en: 'Latest uploads from creators you follow'
	String get dynamicHint => 'Latest uploads from creators you follow';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Playback, picture and network preferences'
	String get settingsHint => 'Playback, picture and network preferences';
}

// Path: video
class Translations$video$en {
	Translations$video$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '$count views'
	String views({required Object count}) => '${count} views';

	/// en: '$count danmaku'
	String danmaku({required Object count}) => '${count} danmaku';

	/// en: 'Unknown uploader'
	String get unknownAuthor => 'Unknown uploader';
}

// Path: placeholder
class Translations$placeholder$en {
	Translations$placeholder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Coming soon'
	String get title => 'Coming soon';

	/// en: 'This module is reserved for a future feature.'
	String get description => 'This module is reserved for a future feature.';
}

// Path: comments
class Translations$comments$en {
	Translations$comments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Comments'
	String get title => 'Comments';

	/// en: 'No comments yet'
	String get empty => 'No comments yet';

	/// en: 'Just now'
	String get justNow => 'Just now';

	/// en: '$count m ago'
	String minutesAgo({required Object count}) => '${count} m ago';

	/// en: '$count h ago'
	String hoursAgo({required Object count}) => '${count} h ago';

	/// en: '$count d ago'
	String daysAgo({required Object count}) => '${count} d ago';
}

// Path: home.sections
class Translations$home$sections$en {
	Translations$home$sections$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'For You'
	String get recommend => 'For You';

	/// en: 'Popular'
	String get popular => 'Popular';

	/// en: 'Ranking'
	String get ranking => 'Ranking';

	/// en: 'Anime'
	String get bangumi => 'Anime';
}

// Path: home.hero
class Translations$home$hero$en {
	Translations$home$hero$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Discover what's on'
	String get title => 'Discover what\'s on';

	/// en: 'Curated videos for your TV'
	String get subtitle => 'Curated videos for your TV';

	/// en: 'Start watching'
	String get play => 'Start watching';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Pili TV',
			'nav.home' => 'Home',
			'nav.categories' => 'Categories',
			'nav.dynamic' => 'Dynamic',
			'nav.profile' => 'Profile',
			'nav.settings' => 'Settings',
			'categories.bangumi' => 'Anime series',
			'categories.guochuang' => 'Chinese anime',
			'categories.animation' => 'Animation',
			'categories.movie' => 'Movies',
			'categories.tv' => 'TV shows',
			'categories.documentary' => 'Documentary',
			'categories.game' => 'Gaming',
			'categories.knowledge' => 'Knowledge',
			'categories.music' => 'Music',
			'categories.life' => 'Lifestyle',
			'categories.dance' => 'Dance',
			'categories.tech' => 'Tech',
			'categories.food' => 'Food',
			'categories.kichiku' => 'Remix',
			'categories.fashion' => 'Fashion',
			'categories.news' => 'News',
			'categories.entertainment' => 'Entertainment',
			'categories.film' => 'Film & TV',
			'common.search' => 'Search',
			'common.loading' => 'Loading...',
			'common.error' => 'Something went wrong',
			'common.retry' => 'Retry',
			'common.more' => 'See all',
			'common.end' => 'You\'re all caught up',
			'common.exitConfirmTitle' => 'Exit app?',
			'common.exitConfirmMessage' => 'Are you sure you want to quit Pili TV?',
			'common.exitBackHint' => 'Press Back again to exit',
			'common.exit' => 'Exit',
			'common.cancel' => 'Cancel',
			'home.title' => 'Recommended for you',
			'home.sections.recommend' => 'For You',
			'home.sections.popular' => 'Popular',
			'home.sections.ranking' => 'Ranking',
			'home.sections.bangumi' => 'Anime',
			'home.hero.title' => 'Discover what\'s on',
			'home.hero.subtitle' => 'Curated videos for your TV',
			'home.hero.play' => 'Start watching',
			'mine.title' => 'Profile',
			'mine.guest' => 'Not signed in',
			'mine.login' => 'Sign in',
			'mine.loginHint' => 'Sign in to sync favourites, history and following',
			'mine.dynamic' => 'Dynamic',
			'mine.dynamicHint' => 'Latest uploads from creators you follow',
			'mine.settings' => 'Settings',
			'mine.settingsHint' => 'Playback, picture and network preferences',
			'video.views' => ({required Object count}) => '${count} views',
			'video.danmaku' => ({required Object count}) => '${count} danmaku',
			'video.unknownAuthor' => 'Unknown uploader',
			'placeholder.title' => 'Coming soon',
			'placeholder.description' => 'This module is reserved for a future feature.',
			'comments.title' => 'Comments',
			'comments.empty' => 'No comments yet',
			'comments.justNow' => 'Just now',
			'comments.minutesAgo' => ({required Object count}) => '${count} m ago',
			'comments.hoursAgo' => ({required Object count}) => '${count} h ago',
			'comments.daysAgo' => ({required Object count}) => '${count} d ago',
			_ => null,
		};
	}
}
