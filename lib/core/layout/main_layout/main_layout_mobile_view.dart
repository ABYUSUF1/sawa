import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'destinations.dart';

class MainLayoutMobileView extends StatelessWidget {
  const MainLayoutMobileView({
    super.key,
    required this.navigationShell,
    required this.theme,
    required this.destinations,
    this.onTabChanged,
  });

  final StatefulNavigationShell navigationShell;
  final ThemeData theme;
  final List<Destinations> destinations;
  final void Function(int)? onTabChanged;

  @override
  Widget build(BuildContext context) {
    final currentDestination = destinations[navigationShell.currentIndex];
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(child: navigationShell),
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: theme.colorScheme.outline, // or any color you want
                      width: isDarkMode ? .1 : .4, // thickness of the divider
                    ),
                  ),
                ),
                child: NavigationBar(
                  backgroundColor: theme.colorScheme.surfaceContainerHigh,
                  indicatorColor: theme.colorScheme.primaryContainer,
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: (index) {
                    onTabChanged?.call(index);
                    navigationShell.goBranch(index);
                  },
                  labelTextStyle: WidgetStateTextStyle.resolveWith((states) {
                    final isSelected = states.contains(WidgetState.selected);
                    return TextStyle(
                      color: isSelected
                          ? theme.colorScheme.onSurface
                          : theme.colorScheme.onSurface.withValues(alpha: .8),
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    );
                  }),
                  destinations: destinations
                      .map(
                        (d) => NavigationDestination(
                          icon: Icon(
                            d.icon,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: .8,
                            ),
                          ),
                          selectedIcon: Icon(
                            d.selectedIcon,
                            color: isDarkMode
                                ? theme.colorScheme.primaryFixedDim
                                : theme.colorScheme.primary,
                          ),
                          label: d.label,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),

        // ✅ Floating button overlay using Stack
        if (currentDestination.floatingIcon != null)
          Positioned(
            right: 16,
            bottom: 140, // Aligns above NavigationBar
            child: Column(
              spacing: 16,
              children: [
                if (currentDestination.upperFloatIcon != null) ...[
                  FadeInUp(
                    key: ValueKey("${currentDestination.label}_upper"),
                    from: 20,
                    curve: Curves.ease,
                    duration: const Duration(milliseconds: 300),
                    child: FloatingActionButton.small(
                      heroTag: "${currentDestination.label}_upper_fab",
                      onPressed: currentDestination.onUpperFloatTapped,
                      child: Icon(currentDestination.upperFloatIcon),
                    ),
                  ),
                ],

                ZoomIn(
                  key: ValueKey("${currentDestination.label}_lower"),
                  curve: Curves.ease,
                  duration: const Duration(milliseconds: 300),
                  child: FloatingActionButton(
                    heroTag: "${currentDestination.label}_main_fab",
                    onPressed: currentDestination.onFloatTapped,
                    child: Icon(currentDestination.floatingIcon),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
