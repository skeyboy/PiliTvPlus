import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/retrofit.dart';

import '../models/login_poll_response.dart';
import '../models/login_qr_response.dart';
import '../models/nav_response.dart';
import '../models/nav_stat_response.dart';
import '../models/play_url_response.dart';
import '../models/popular_response.dart';
import '../models/reply_response.dart';
import '../models/related_response.dart';
import '../models/region_response.dart';
import '../models/video_detail_response.dart';
import 'pili_constants.dart';

part 'pili_api.g.dart';

/// Retrofit client for the Bilibili web endpoints used by the TV feed.
@RestApi(baseUrl: 'https://api.bilibili.com')
abstract class PiliApi {
  factory PiliApi(Dio dio, {String baseUrl}) = _PiliApi;

  /// Real popular feed: `/x/web-interface/popular`.
  @GET('/x/web-interface/popular')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<PopularResponse> popular({
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// Placeholder for the web recommendation feed.
  @GET('/x/web-interface/wbi/index/top/feed/rcmd')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<PopularResponse> recommend({
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// Placeholder for the web ranking feed.
  @GET('/x/web-interface/ranking/v2')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<PopularResponse> ranking({@Query('rid') int rid = 0});

  /// Region feed: `/x/web-interface/newlist` (`data.archives`).
  ///
  /// The newer `dynamic/region` counterpart answers -404 without a WBI
  /// signature, so the paged `newlist` endpoint is used instead.
  @GET('/x/web-interface/newlist')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<RegionResponse> region({
    @Query('rid') required int rid,
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// Video detail: `/x/web-interface/view`.
  @GET('/x/web-interface/view')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<VideoDetailResponse> detail({@Query('bvid') required String bvid});

  /// Videos related to [bvid]; used by the detail page rail.
  @GET('/x/web-interface/archive/related')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<RelatedResponse> related({@Query('bvid') required String bvid});

  /// Comments under a video: `/x/v2/reply/main`.
  ///
  /// Anonymous access works with the same UA/Referer headers as the other web
  /// endpoints. `oid` is the numeric `aid` from the video detail payload.
  @GET('/x/v2/reply/main')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<ReplyResponse> comments({
    @Query('oid') required int oid,
    @Query('next') int next = 0,
    @Query('ps') int pageSize = 20,
    @Query('type') int type = 1,
    @Query('mode') int mode = 3,
  });

  /// Progressive MP4 stream for one part of a video.
  ///
  /// `fnval=0` asks for a single MP4 file instead of a DASH manifest, which is
  /// what ExoPlayer's simplest pipeline can play without a custom extractor.
  @GET('/x/player/playurl')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<PlayUrlResponse> playUrl({
    @Query('bvid') required String bvid,
    @Query('cid') required int cid,
    @Query('qn') int quality = 64,
    @Query('fnval') int fnval = 0,
    @Query('fnver') int fnver = 0,
    @Query('fourk') int fourk = 1,
  });

  /// Plain XML danmaku file for one part (`cid`).
  ///
  /// `comment.bilibili.com` is a separate host from the JSON API, so the
  /// absolute URL keeps this endpoint on the same Dio client (cookies,
  /// retries and web headers) as every other request. Retrofit returns
  /// `String` here, i.e. `ResponseType.plain`, not decoded JSON.
  @GET('${PiliApiConstants.danmakuBaseUrl}/{cid}.xml')
  @Headers(<String, dynamic>{
    'User-Agent': PiliApiConstants.webUserAgent,
    'Referer': PiliApiConstants.referer,
  })
  Future<String> danmaku(@Path('cid') int cid);

  /// Starts a login QR handshake.
  ///
  /// Absolute URL on purpose: the passport endpoints only exist on
  /// [PiliApiConstants.passportBaseUrl] — the shared `api.bilibili.com` base
  /// answers 404 for them. Dio keeps the absolute path as-is, so the shared
  /// client (and its cookie/retry interceptors) is still reused.
  @GET('${PiliApiConstants.passportBaseUrl}/x/passport-login/web/qrcode/generate')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<LoginQrResponse> loginQrGenerate();

  /// Polls the QR handshake state.
  @GET('${PiliApiConstants.passportBaseUrl}/x/passport-login/web/qrcode/poll')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<LoginPollResponse> loginQrPoll({
    @Query('qrcode_key') required String qrcodeKey,
  });

  /// Current account state for the cookies attached by the Dio interceptor.
  @GET('/x/web-interface/nav')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<NavResponse> nav();

  /// Following / follower / dynamic counters of the signed-in account.
  @GET('/x/web-interface/nav/stat')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<NavStatResponse> navStat();

  // The three account-library endpoints all reuse the popular feed's payload
  // shape, so they are decoded as raw JSON by the repository instead of adding
  // four near-identical response classes. Returning `String` keeps Retrofit's
  // generated code trivial and lets one parser serve every endpoint.

  /// Favourites folders created by [mid] (requires the account cookie).
  @GET('/x/v3/fav/folder/created/list')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<String> favFolders({
    @Query('up_mid') required int mid,
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// Videos inside one favourites folder.
  @GET('/x/v3/fav/resource/list')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<String> favResources({
    @Query('media_id') required int mediaId,
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// "Watch later" list of the signed-in account.
  @GET('/x/v2/history/toview/web')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<String> watchLater({
    @Query('pn') int page = 1,
    @Query('ps') int pageSize = 20,
  });

  /// Watch history, paged by the opaque `max` cursor returned by the API.
  @GET('/x/web-interface/history/cursor')
  @Headers(<String, dynamic>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  })
  Future<String> history({
    @Query('max') int max = 0,
    @Query('ps') int pageSize = 20,
  });
}
