import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../riverpod/chat_filter_provider.dart';

class ChatsArchivedButton extends ConsumerWidget {
  const ChatsArchivedButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final archivedUnreadCount = ref.watch(archivedCountProvider);

    return SliverToBoxAdapter(
      child: ListTile(
        leading: const Icon(IconsaxPlusLinear.archive),
        title: Text(context.tr(LocaleKeys.chat_archived)),
        trailing: archivedUnreadCount > 0
            ? CircleAvatar(
                radius: 10,
                backgroundColor: theme.colorScheme.primary,
                child: Text(
                  archivedUnreadCount.toString(),
                  style: TextStyle(
                    fontSize: 10,
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
        // onTap: () => context.pushNamed(AppRouteNames.archivedChats),
      ),
    );
  }
}
