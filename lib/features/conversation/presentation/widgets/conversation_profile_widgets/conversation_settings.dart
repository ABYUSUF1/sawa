import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/features/conversation/presentation/args/conversation_profile_args.dart';

class ConversationSettings extends StatelessWidget {
  final ConversationProfileArgs args;
  const ConversationSettings({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SettingsTile(
          icon: IconsaxPlusLinear.notification,
          title: "Notifications",
          subtitle: "Mute, tones, vibrate",
          onTap: () {},
        ),
        _SettingsTile(
          icon: IconsaxPlusLinear.timer_1,
          title: "Disappearing messages",
          subtitle: "Off",
          onTap: () {},
        ),
        _SettingsTile(
          icon: IconsaxPlusLinear.lock,
          title: "Encryption",
          subtitle: "Messages are end-to-end encrypted",
          onTap: () {},
        ),
        _SettingsTile(
          icon: IconsaxPlusLinear.lovely,
          title: "Add to favorites",
          subtitle: null,
          onTap: () {},
        ),
        _SettingsTile(
          icon: IconsaxPlusLinear.message_remove,
          title: "Clear chat",
          subtitle: null,
          onTap: () {},
        ),
        // Add a divider to separate the destructive actions from the settings
        const Divider(),
        _SettingsTile(
          icon:
              IconsaxPlusLinear.forbidden, // Using 'forbidden' or 'danger' icon
          title: "Block ${args.name}",
          onTap: () {},
          isDestructive: true, // This triggers the red styling
        ),
        _SettingsTile(
          icon: IconsaxPlusLinear.flag,
          title: "Report ${args.name}",
          onTap: () {},
          isDestructive: true,
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final bool isDestructive; // New parameter

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.isDestructive = false, // Defaults to normal color
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Choose the color based on whether it is a destructive action
    final Color activeColor = isDestructive
        ? theme.colorScheme.error
        : theme.colorScheme.onSurfaceVariant;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(icon, size: 24, color: activeColor),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: isDestructive ? theme.colorScheme.error : null,
        ),
      ),
      subtitle: (subtitle != null && subtitle!.isNotEmpty)
          ? Text(
              subtitle!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          : null,
    );
  }
}
