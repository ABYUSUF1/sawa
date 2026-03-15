import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/core/riverpod/auth/global_auth_provider.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/core/services/media_picker/media_picker_sheet.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';

import '../widgets/profile_avatar.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(globalAuthProvider).value!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProfileAvatar(imageUrl: user.profileImage),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: () async {
                await MediaPickerSheet.show(
                  context,
                  allowMultiple: true,
                  maxWidth: 1000,
                  maxHeight: 1000,
                  imageQuality: 85,
                );
              },
              label: const Text(
                'Change Photo',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              icon: const Icon(Icons.camera_alt),
            ),
            const SizedBox(height: 30),
            ListTile(
              onTap: () => context.pushNamed(AppRouteNames.updateProfileName),
              leading: const Icon(IconsaxPlusLinear.user),
              title: const Text('Profile Name'),
              subtitle: Text(user.profileName ?? "N/A"),
            ),
            ListTile(
              onTap: () => context.pushNamed(AppRouteNames.updateBio),
              leading: const Icon(IconsaxPlusLinear.info_circle),
              title: const Text('Bio'),
              subtitle: Text(user.bio ?? 'N/A'),
            ),
            ListTile(
              leading: const Icon(IconsaxPlusLinear.call),
              title: const Text('Phone'),
              subtitle: Text(formatPhoneForUI(user.phoneNumber)),
            ),
          ],
        ),
      ),
    );
  }
}
