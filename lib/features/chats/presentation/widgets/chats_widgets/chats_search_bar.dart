import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/widgets/text_field_widgets/custom_search_field.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../riverpod/chat_search_provider.dart';

class ChatsSearchBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const ChatsSearchBar({super.key});

  @override
  ConsumerState<ChatsSearchBar> createState() => _ChatsSearchBarState();

  @override
  Size get preferredSize => const Size.fromHeight(72.0);
}

class _ChatsSearchBarState extends ConsumerState<ChatsSearchBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 12.0),
      child: CustomSearchField(
        hintText: context.tr(LocaleKeys.common_search_chats),
        controller: _controller,
        onChanged: (value) =>
            ref.read(chatSearchQueryProvider.notifier).state = value,
        onClear: () {
          _controller.clear();
          ref.read(chatSearchQueryProvider.notifier).state = '';
        },
      ),
    );
  }
}
