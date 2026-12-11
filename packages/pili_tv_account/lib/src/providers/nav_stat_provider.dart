import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'auth_providers.dart';

part 'nav_stat_provider.g.dart';

/// Following / follower / dynamic counters of the signed-in account.
///
/// Watches [authSessionProvider], so signing in or out re-fetches the counters
/// (and drops straight back to `null` for a guest) without an explicit refresh.
/// The repository never throws: a failure surfaces as `null` and the Mine page
/// renders its `-` placeholder.
@Riverpod(keepAlive: true)
Future<NavStat?> navStat(Ref ref) async {
  final AuthSession session = ref.watch(authSessionProvider);
  if (!session.isLogin) {
    return null;
  }
  return getIt<AuthRepository>().loadStat();
}
