import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/riverpod/app_life_cycle_provider.dart';
import 'package:sawa/core/riverpod/notification_provider.dart';
import 'package:sawa/core/router/app_router.dart';
import 'package:sawa/core/theme/app_theme.dart';
import 'package:sawa/core/riverpod/theme_providers.dart';

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();

    // Initialize app lifecycle AFTER the widget is fully built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // This ensures the presence service starts when the app launches
      ref.read(appLifecycleProvider);

      // ✅ FIX: Read the initializer provider to trigger the full chain
      ref.read(notificationInitializerProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'SAWA',
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      themeMode: themeMode,
      routerConfig: appRouter,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      builder: (context, child) {
        // ✅ FIX: Set system UI style synchronously, no postFrameCallback needed
        // Use Theme.of(context) which is already resolved
        final isDark = Theme.of(context).brightness == Brightness.dark;

        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle(
            systemNavigationBarColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHigh,
            systemNavigationBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
          ),
        );

        return child!;
      },
    );
  }
}
