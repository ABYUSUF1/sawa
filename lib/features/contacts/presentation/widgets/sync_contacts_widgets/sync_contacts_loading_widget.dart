import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/widgets/custom_empty_widget.dart';

class SyncContactsLoadingWidget extends StatelessWidget {
  const SyncContactsLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FadeInDown(
      from: 50,
      duration: const Duration(milliseconds: 500),
      curve: Curves.ease,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomEmptyWidget(
              svgImage: AppAssets.illustrationsSync,
              title: "Syncing Contacts",
              desc: "Finding your friends on Sawa...",
            ),
            const SizedBox(height: 200),
            Text(
              "This won't take long..",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(),
            ),
          ],
        ),
      ),
    );
  }
}
