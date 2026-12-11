import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // slang: device locale with typed fallback to English.
  LocaleSettings.useDeviceLocale();

  // get_it + injectable: register Dio, Retrofit client and repositories.
  await configureDataDependencies();

  runApp(
    TranslationProvider(
      child: const ProviderScope(child: PiliTvApp()),
    ),
  );
}
