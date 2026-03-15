import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../riverpod/app_contacts_providers.dart';

class ContactsPopMenuButton extends StatelessWidget {
  final WidgetRef ref;
  const ContactsPopMenuButton({super.key, required this.ref});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'refresh', child: Text('Refresh contacts')),
      ],
      onSelected: (value) async {
        if (value == 'refresh') {
          await ref
              .read(appContactsNotifierProvider.notifier)
              .refreshSyncContacts();
        }
      },
    );
  }
}
