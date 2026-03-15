// lib/core/layout/panel_navigator.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/core/layout/responsive_layout.dart';

import 'detail_panel_provider.dart';

class PanelNavigator {
  /// On tablet  → renders [widget] in the right panel.
  /// On mobile  → pushes [routeName] with [extra] via GoRouter.
  static void push({
    required BuildContext context,
    required WidgetRef ref,
    required Widget widget, // shown on tablet
    required String routeName, // pushed on mobile
    Object? extra,
  }) {
    if (!ResponsiveLayout.isMobile(context)) {
      ref.read(detailPanelProvider.notifier).state = widget;
    } else {
      context.pushNamed(routeName, extra: extra);
    }
  }
}
