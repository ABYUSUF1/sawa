import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/core/riverpod/auth/global_auth_provider.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';
import 'package:sawa/generated/locale_keys.g.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(globalAuthProvider).value;

    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusLinear.search_normal_1),
            onPressed: () {
              // Save settings action
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: theme.colorScheme.outline, width: .3),
              ),
              minVerticalPadding: 20,
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: user?.profileImage != null
                    ? CachedNetworkImage(
                        imageUrl: user!.profileImage!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) => Icon(
                          IconsaxPlusLinear.user,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      )
                    : Icon(
                        IconsaxPlusLinear.user,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
              ),
              title: Text(
                user!.profileName ?? formatPhoneForUI(user.phoneNumber),
                style: theme.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(user.bio ?? "No bio"),
              trailing: const Icon(Icons.edit),
              onTap: () {
                context.pushNamed(AppRouteNames.profile);
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.key),
              title: const Text('Account'),
              subtitle: Text("Security, email"),
              onTap: () {
                context.pushNamed(AppRouteNames.account);
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.shield_security),
              title: const Text('Privacy'),
              subtitle: const Text('Manage your privacy settings'),
              onTap: () {
                // Navigate to privacy settings
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.notification),
              title: const Text('Notifications'),
              subtitle: const Text('Messages, groups & calls'),
              onTap: () {
                // Navigate to notification settings
              },
            ),
            ListTile(
              leading: const Icon(Icons.color_lens_outlined),
              title: const Text('Appearance'),
              subtitle: const Text('Theme, font size'),
              onTap: () {
                context.pushNamed(AppRouteNames.appearance);
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.global),
              title: const Text('Language'),
              subtitle: Text(
                context.locale.languageCode == 'en' ? 'English' : 'العربية',
              ),
              onTap: () async {
                final locale = context.locale.languageCode == 'en'
                    ? const Locale('ar')
                    : const Locale('en');
                await context.setLocale(locale);
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.user_add),
              title: Text(context.tr(LocaleKeys.common_invite_friend)),
              subtitle: const Text('Share the app with a friend'),
              onTap: () {
                // Navigate to about page
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.info_circle),
              title: const Text('About'),
              subtitle: const Text('Terms, privacy policy'),
              onTap: () {
                // Navigate to about page
              },
            ),
          ],
        ),
      ),
    );
  }
}
