import 'package:flutter/material.dart';

class SyncContactsErrorWidget extends StatelessWidget {
  const SyncContactsErrorWidget({
    super.key,
    required this.errMessage,
    required this.onRetry,
  });

  final String errMessage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPermanent = errMessage.contains("permanently denied");

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Swap icon based on error type
          Icon(
            isPermanent ? Icons.settings_suggest : Icons.error_outline,
            size: 80,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 24),
          Text(
            isPermanent ? "Permission Required" : "Sync Failed",
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            isPermanent
                ? "Please enable contacts in settings to find your friends."
                : errMessage, // Show friendly network error
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: onRetry,
            icon: Icon(isPermanent ? Icons.open_in_new : Icons.refresh),
            label: Text(isPermanent ? "Open Settings" : "Try Again"),
          ),
        ],
      ),
    );
  }
}
