import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';

import 'nav_stat_provider.dart';
import 'user_library_provider.dart';

/// Run-only incognito mode for content requests.
///
/// The profile stays signed in locally; [AuthRepository] suppresses the account
/// cookie on ordinary content endpoints. Account data providers are invalidated
/// on every toggle so the library panes immediately reflect the new mode.
final authPrivacyProvider = NotifierProvider<AuthPrivacyNotifier, bool>(
  AuthPrivacyNotifier.new,
);

class AuthPrivacyNotifier extends Notifier<bool> {
  @override
  bool build() => getIt<AuthRepository>().isAnonymous;

  void set(bool anonymous) {
    if (state == anonymous) return;
    getIt<AuthRepository>().setAnonymous(anonymous);
    state = anonymous;
    ref.invalidate(navStatProvider);
    ref.invalidate(favFoldersProvider);
    ref.invalidate(userFeedProvider);
  }
}
