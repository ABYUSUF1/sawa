import 'dart:async';
import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/services/local/objectbox/object_box_service.dart';
import 'core/services/local/objectbox/object_box_provider.dart';
import 'core/services/local/shared_preference/shared_prefs_provider.dart';
import 'features/chats/data/data_source/chats_local_data_source.dart';
import 'features/chats/presentation/riverpod/chat_rooms_providers.dart';
import 'my_app.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // Suppress network errors that Flutter catches inside the widget tree
      // (e.g. image loading failures while offline)
      FlutterError.onError = (FlutterErrorDetails details) {
        if (_isOfflineError(details.exception)) {
          debugPrint(
            '[Offline] Suppressed widget error: ${details.exception.runtimeType}',
          );
          return;
        }
        FlutterError.presentError(details);
      };

      await Supabase.initialize(
        url: 'https://dxwdvdjilhfchyxxiisw.supabase.co',
        anonKey: 'sb_publishable_Qs23uFjAKYIjwbzBytD2EQ_-dDAs-kC',
      );

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      await EasyLocalization.ensureInitialized();

      final objectBox = await ObjectBoxService.getInstance();
      final sharedPrefs = await SharedPreferences.getInstance();

      runApp(
        ProviderScope(
          overrides: [
            objectBoxProvider.overrideWithValue(objectBox),
            sharedPreferencesProvider.overrideWithValue(sharedPrefs),
            chatRoomsLocalDataSourceProvider.overrideWithValue(
              ChatRoomsLocalDataSource(objectBox),
            ),
          ],
          child: EasyLocalization(
            supportedLocales: const [Locale('en'), Locale('ar')],
            path: 'assets/translations',
            startLocale: const Locale('en'),
            fallbackLocale: const Locale('en'),
            useOnlyLangCode: true,
            ignorePluralRules: false,
            child: DevicePreview(enabled: false, builder: (_) => const MyApp()),
          ),
        ),
      );
    },
    // Catches unhandled async errors that escape all try/catch blocks —
    // most importantly GoTrue's internal JWT refresh timer which throws
    // AuthRetryableFetchException into the root zone when offline.
    (Object error, StackTrace stack) {
      if (_isOfflineError(error)) {
        debugPrint('[Offline] Suppressed async error: ${error.runtimeType}');
        return;
      }
      // Anything else is a real bug — keep it visible
      debugPrint('[ERROR] Unhandled exception: $error\n$stack');
    },
  );
}

/// True for errors that are expected and harmless when the device is offline.
bool _isOfflineError(Object error) {
  if (error is AuthRetryableFetchException) return true;
  final msg = error.toString().toLowerCase();
  return msg.contains('socketexception') ||
      msg.contains('failed host lookup') ||
      msg.contains('clientexception') ||
      msg.contains('network is unreachable') ||
      msg.contains('connection refused');
}
