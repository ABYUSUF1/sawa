import 'package:flutter/material.dart';
import 'package:sawa/core/utils/constant/layout_constant.dart';
import 'package:sawa/core/widgets/buttons/custom_elevated_button.dart';
import 'package:sawa/core/widgets/text_field_widgets/custom_text_field.dart';

class UpdateProfileNameView extends StatelessWidget {
  const UpdateProfileNameView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      appBar: AppBar(title: const Text('Update Profile Name')),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: kMobileWidth,
          child: CustomElevatedButton(label: "Save", onTap: () {}),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMobileWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                CustomTextField(
                  hintText: 'Profile Name',
                  title: 'Profile Name',
                ),
                Text(
                  "People will see this name if you interact with them and they don't have you saved as contact.",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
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
