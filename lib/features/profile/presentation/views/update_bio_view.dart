import 'package:flutter/material.dart';

import '../../../../core/utils/constant/layout_constant.dart';
import '../../../../core/widgets/buttons/custom_elevated_button.dart';
import '../../../../core/widgets/text_field_widgets/custom_text_field.dart';

class BioOption {
  final String title;
  final String emoji; // Changed from IconData to String

  const BioOption({required this.title, required this.emoji});
}

class UpdateBioView extends StatelessWidget {
  const UpdateBioView({super.key});

  @override
  Widget build(BuildContext context) {
    // Matching the items from your screenshot
    const List<BioOption> bioOptions = [
      BioOption(title: "Free to chat", emoji: "🟢"),
      BioOption(title: "Slow to respond", emoji: "⏰"),
      BioOption(title: "Hanging with friends", emoji: "🤣"),
      BioOption(title: "Traveling", emoji: "✈️"),
      BioOption(title: "Excited!", emoji: "🔥"),
    ];

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      appBar: AppBar(title: const Text('Update Bio')),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: kMobileWidth,
          child: CustomElevatedButton(label: "Save", onTap: () {}),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMobileWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bio Input Section
                CustomTextField(hintText: 'Bio', title: 'Bio'),
                const SizedBox(height: 30),
                Text(
                  "Select",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),

                // Mapping the Emoji Options
                ...bioOptions.map(
                  (option) => ListTile(
                    onTap: () {},
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    leading: Text(
                      option.emoji,
                      style: const TextStyle(fontSize: 24),
                    ),
                    title: Text(option.title, style: theme.textTheme.bodyLarge),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
