import '../models/feed_tab.dart';
import '../models/video_card_model.dart';

/// Offline sample cards used for non-popular tabs and as a network fallback.
abstract final class MockFeed {
  /// Mock data is available for pages 1..5; page 6 and beyond are empty.
  static const int maxPage = 5;

  /// Guaranteed minimum number of cards per mock page.
  static const int itemsPerPage = 8;

  static const Map<FeedTab, List<String>> _titles = <FeedTab, List<String>>{
    FeedTab.recommend: <String>[
      '深夜食堂：一口锅煮出的治愈感',
      '周末去海边，记录风的形状',
      '用十分钟讲清太空望远镜',
      '手冲咖啡入门：从豆子到杯子',
      '老城漫步｜巷子里的烟火气',
      '把阳台改造成迷你植物园',
      '一个人也要好好吃饭',
      '镜头里的城市日出',
    ],
    FeedTab.popular: <String>[
      '当代年轻人的周末图鉴',
      '当钢琴遇上电子乐，全场沸腾',
      '徒步雪山：在云海之上醒来',
      '三分钟看懂芯片是怎么造出来的',
      '一只猫如何占领整个办公室',
      '街头采访：你最想对十年前的自己说什么',
      '把旧房改造成理想小屋',
      '打工人下班后的两小时',
    ],
    FeedTab.ranking: <String>[
      '全站排行榜第一：这就是热爱',
      '高分动画混剪：每一帧都值得收藏',
      '年度神曲现场版，弹幕全刷屏了',
      '硬核科普：从零推导相对论',
      '游戏速通世界纪录背后的故事',
      '国风舞蹈：一袭红衣惊艳全场',
      '纪录片精选：地球的另一面',
      '网友票选最治愈的八分钟',
    ],
    FeedTab.bangumi: <String>[
      '新番导读：这一季不能错过的作品',
      '经典重映：那年夏天的蝉鸣',
      '番剧 OP 钢琴改编版',
      '动画里的城市原型巡礼',
      '声优访谈：角色背后的声音',
      '国创动画十年回顾',
      '剧场版前瞻：制作组放了哪些彩蛋',
      '周末补番清单｜治愈系合集',
    ],
  };

  static const List<String> _authors = <String>[
    '小满的日常',
    '影像研究所',
    '阿哲讲科学',
    '一只栗子',
    '慢镜头工作室',
    '海边日记',
    '城市观察员',
    '深夜放映厅',
  ];

  static const Map<FeedTab, String> _badges = <FeedTab, String>{
    FeedTab.recommend: '为你推荐',
    FeedTab.popular: '热门',
    FeedTab.ranking: '排行榜',
    FeedTab.bangumi: '番剧',
  };

  static const Map<int, List<String>> _categoryTitles = <int, List<String>>{
    13: <String>[
      '新番速递：这一季的治愈良药',
      '恋爱番补完计划：心动瞬间合集',
      '异世界番还能这么拍？',
      '催泪名场面：请自备纸巾',
      'OP 精选：前奏一响就起鸡皮疙瘩',
      '本季最值得追的八部新番',
      '番剧里的夏天，永远有蝉鸣',
      '声优访谈：一句话切换三种声线',
    ],
    168: <String>[
      '国创三年：这些作品值得二刷',
      '水墨风打戏：一帧一画皆是功夫',
      '国产番剧的工业化之路',
      '国创剧场版正式预告解析',
      '仙侠世界观搭建：从设定到成片',
      '国创区UP主联合投稿',
      '那些年被低估的国创佳作',
      '国创角色人气投票结果公布',
    ],
    1: <String>[
      '动画区年度最佳单集盘点',
      '手绘逐帧：一段打戏画了三个月',
      '动画分镜里的隐藏细节',
      'MAD 剪辑：把情绪拉到顶点',
      '短篇动画：一只猫的一天',
      '作画崩坏还是神来之笔',
      '动画配乐背后的作曲家',
      '三分钟学完十二种动画风格',
    ],
    23: <String>[
      '五分钟看懂这部悬疑神作的叙事诡计',
      '年度最佳电影，我投它一票',
      '经典修复版重映，影院见',
      '电影里的长镜头是怎么拍的',
      '冷门佳片推荐：被低估的宝藏',
      '反派为什么比主角更迷人',
      '一句话讲完这部科幻大片的设定',
      '电影配乐：那些过耳不忘的旋律',
    ],
    11: <String>[
      '年代剧里的烟火人间',
      '这部剧的群像刻画太真实了',
      '年度口碑剧集追更指南',
      '一场戏拍出十年光阴',
      '编剧视角：这句台词改了十七遍',
      '悬疑剧反转盘点，你猜中几个',
      '配角比主角还出彩的剧',
      '剧集里的城市，你去过几个',
    ],
    177: <String>[
      '纪录片推荐：镜头下的中国山河',
      '跟拍三年，记录一条街的变迁',
      '自然纪录片里的顶级伪装大师',
      '他们在大山里守了三十年',
      '美食纪录片：一碗面的诞生',
      '航拍四季：草原的颜色在变',
      '深海探秘：光照不到的地方',
      '纪录片导演的拍摄手记',
    ],
    4: <String>[
      '主机游戏新作试玩：难度拉满',
      '速通世界纪录再被刷新',
      '独立游戏推荐：三个人的团队做了五年',
      '游戏里那些细思极恐的设定',
      '开荒实况：第一次下本全灭',
      '怀旧游戏重制，童年回来了',
      '游戏音乐现场演奏会',
      '一局游戏看懂这套战斗系统',
    ],
    36: <String>[
      '三分钟讲清楚什么是熵',
      '硬核科普：从零理解相对论',
      '历史上的今天：一场改变世界的会议',
      '数学之美：一个公式的诞生',
      '心理学实验：人为什么会从众',
      '经济学入门：通货膨胀到底怎么来的',
      '天文观测入门：如何看懂星图',
      '为什么天空是蓝色的',
    ],
  };

  static const Map<int, String> _categoryBadges = <int, String>{
    13: '番剧',
    168: '国创',
    1: '动画',
    23: '电影',
    11: '电视剧',
    177: '纪录片',
    4: '游戏',
    36: '知识',
  };

  /// Returns deterministic sample cards for [tab] and [page].
  ///
  /// Page 1 keeps the historic card ids; later pages use a seed of
  /// `${tab.name}-$page-$i` so every page contains distinct offline content.
  static List<VideoCardModel> forTab(
    FeedTab tab, {
    int page = 1,
    int pageSize = itemsPerPage,
  }) {
    final currentPage = page < 1 ? 1 : page;
    if (currentPage > maxPage) {
      return const <VideoCardModel>[];
    }

    final titles = _titles[tab] ?? _titles[FeedTab.recommend]!;
    final badge = _badges[tab] ?? '';
    final count = pageSize < itemsPerPage ? itemsPerPage : pageSize;

    return List<VideoCardModel>.generate(count, (index) {
      final seed = '${tab.name}-$currentPage-$index';
      final titleIndex = (index + (currentPage - 1) * 2) % titles.length;
      return VideoCardModel(
        id: currentPage == 1 ? 'mock-${tab.name}-${index + 1}' : 'mock-$seed',
        title: currentPage == 1
            ? titles[titleIndex]
            : '${titles[titleIndex]} · 第${currentPage}期',
        coverUrl: 'https://picsum.photos/seed/pili-tv-$seed/640/360',
        author: _authorFor(index, currentPage),
        badge: badge,
        durationSeconds: _durationFor(index, currentPage),
        viewCount: _viewCountFor(index, currentPage),
        danmakuCount: _danmakuFor(index, currentPage),
      );
    }, growable: false);
  }

  /// Returns deterministic sample cards for region [rid] and [page].
  ///
  /// Mirrors [forTab]; unknown rids fall back to the rid 13 titles.
  static List<VideoCardModel> forCategory(
    int rid, {
    int page = 1,
    int pageSize = itemsPerPage,
  }) {
    final currentPage = page < 1 ? 1 : page;
    if (currentPage > maxPage) {
      return const <VideoCardModel>[];
    }

    final titles = _categoryTitles[rid] ?? _categoryTitles[13]!;
    final badge = _categoryBadges[rid] ?? '';
    final count = pageSize < itemsPerPage ? itemsPerPage : pageSize;

    return List<VideoCardModel>.generate(count, (index) {
      final seed = 'rid$rid-$currentPage-$index';
      final titleIndex = (index + (currentPage - 1) * 2) % titles.length;
      return VideoCardModel(
        id: currentPage == 1
            ? 'mock-rid$rid-${index + 1}'
            : 'mock-rid$rid-$currentPage-$index',
        title: currentPage == 1
            ? titles[titleIndex]
            : '${titles[titleIndex]} · 第${currentPage}期',
        coverUrl: 'https://picsum.photos/seed/pili-tv-$seed/640/360',
        author: _authorFor(index, currentPage),
        badge: badge,
        durationSeconds: _durationFor(index, currentPage),
        viewCount: _viewCountFor(index, currentPage),
        danmakuCount: _danmakuFor(index, currentPage),
      );
    }, growable: false);
  }

  static String _authorFor(int index, int page) =>
      _authors[(index + page - 1) % _authors.length];

  static int _durationFor(int index, int page) =>
      185 + ((index + page * 13) % 24) * 47;

  static int _viewCountFor(int index, int page) =>
      128000 + ((index + page * 7) % 24) * 35670;

  static int _danmakuFor(int index, int page) =>
      760 + ((index + page * 3) % 24) * 233;

  /// Whether another mock page can be loaded after [page].
  static bool hasMore(int page) => page >= 1 && page < maxPage;

  /// Finds the first-page mock card whose id matches [bvid].
  static VideoCardModel? findCard(String bvid) {
    for (final tab in FeedTab.values) {
      for (final card in forTab(tab)) {
        if (card.id == bvid) {
          return card;
        }
      }
    }
    return null;
  }

  /// Returns the tab containing the first-page mock card with [bvid].
  static FeedTab? tabForBvid(String bvid) {
    for (final tab in FeedTab.values) {
      for (final card in forTab(tab)) {
        if (card.id == bvid) {
          return tab;
        }
      }
    }
    return null;
  }
}
