import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../riverpod/chat_filter_provider.dart';

class ChatsFilterChipsList extends ConsumerWidget {
  const ChatsFilterChipsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(chatFilterProvider);
    final theme = Theme.of(context);

    // Pairs of (label, ChatFilter value)
    final filters = [
      (context.tr(LocaleKeys.chat_filters_all), ChatFilter.all),
      (context.tr(LocaleKeys.chat_filters_unread), ChatFilter.unread),
      (context.tr(LocaleKeys.chat_filters_groups), ChatFilter.groups),
      ('Direct', ChatFilter.direct), //TODO: add translation
    ];

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 52.0,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          itemCount: filters.length,
          itemBuilder: (context, index) {
            final (label, filter) = filters[index];
            final isSelected = selectedFilter == filter;

            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: FilterChip(
                label: Text(label),
                selected: isSelected,
                onSelected: (_) =>
                    ref.read(chatFilterProvider.notifier).state = filter,
                selectedColor: theme.colorScheme.primaryContainer,
                labelStyle: TextStyle(
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  side: BorderSide(
                    color: isSelected
                        ? Colors.transparent
                        : theme.colorScheme.outline,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
