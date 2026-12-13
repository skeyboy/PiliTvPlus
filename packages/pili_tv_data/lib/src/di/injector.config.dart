// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pili_tv_data/src/api/pili_api.dart' as _i328;
import 'package:pili_tv_data/src/auth/auth_session_store.dart' as _i776;
import 'package:pili_tv_data/src/auth/login_ticket.dart' as _i172;
import 'package:pili_tv_data/src/auth/session_cookies.dart' as _i4;
import 'package:pili_tv_data/src/di/injector.dart' as _i414;
import 'package:pili_tv_data/src/repositories/auth_repository.dart' as _i382;
import 'package:pili_tv_data/src/repositories/pili_repository.dart' as _i610;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final piliDataModule = _$PiliDataModule();
    gh.lazySingleton<_i4.SessionCookies>(() => _i4.SessionCookies());
    gh.lazySingleton<_i361.Dio>(
      () => piliDataModule.dio(gh<_i4.SessionCookies>()),
    );
    gh.lazySingleton<_i776.AuthSessionStore>(
      () => _i776.PrefsAuthSessionStore(),
    );
    gh.lazySingleton<_i328.PiliApi>(
      () => piliDataModule.piliApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i172.LoginTicketResolver>(
      () => piliDataModule.loginTicketResolver(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i382.AuthRepository>(
      () => _i382.AuthRepositoryImpl(
        gh<_i328.PiliApi>(),
        gh<_i776.AuthSessionStore>(),
        gh<_i4.SessionCookies>(),
        gh<_i172.LoginTicketResolver>(),
      ),
    );
    gh.lazySingleton<_i610.PiliRepository>(
      () => _i610.PiliRepositoryImpl(gh<_i328.PiliApi>()),
    );
    return this;
  }
}

class _$PiliDataModule extends _i414.PiliDataModule {}
