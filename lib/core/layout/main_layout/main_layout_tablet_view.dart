import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'destinations.dart';
import 'detail_panel_provider.dart';
import 'main_layout_mobile_view.dart';

class MainLayoutTabletView extends ConsumerWidget {
  const MainLayoutTabletView({
    super.key,
    required this.navigationShell,
    required this.theme,
    required this.destinations,
  });

  final StatefulNavigationShell navigationShell;
  final ThemeData theme;
  final List<Destinations> destinations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailWidget = ref.watch(detailPanelProvider);
    final currentDestination = destinations[navigationShell.currentIndex];

    return Row(
      children: [
        Expanded(
          flex: 5,
          child: MainLayoutMobileView(
            navigationShell: navigationShell,
            theme: theme,
            destinations: destinations,
            // Clear detail when tab changes
            onTabChanged: (index) {
              ref.read(detailPanelProvider.notifier).state = null;
            },
          ),
        ),
        VerticalDivider(
          width: 1,
          thickness: 0.4,
          color: theme.colorScheme.outline,
        ),
        Expanded(
          flex: 7,
          // Detail panel overrides default panel when something is selected
          child: detailWidget ?? currentDestination.defaultTabletPanel,
        ),
      ],
    );
  }
}
