import 'package:flutter/material.dart';

class ConversationAppBarActions extends StatelessWidget {
  const ConversationAppBarActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const BackButton(),
        PopupMenuButton(
          itemBuilder: (context) => const [
            PopupMenuItem(child: Text("Share")),
            PopupMenuItem(child: Text("Call")),
            PopupMenuItem(child: Text("Video Call")),
          ],
        ),
      ],
    );
  }
}
