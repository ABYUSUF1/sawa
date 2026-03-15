import 'package:flutter/material.dart';
import 'package:sawa/core/utils/enums/status_action.dart';

class AddStatusActionList extends StatelessWidget {
  final ValueChanged<StatusAction> onTap;
  const AddStatusActionList({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 84,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: StatusAction.values.length,
        // separatorBuilder gives us consistent gap without per-item padding
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final action = StatusAction.values[index];
          return StatusActionTile(action: action, onTap: () => onTap(action));
        },
      ),
    );
  }
}

class StatusActionTile extends StatelessWidget {
  final StatusAction action;
  final VoidCallback onTap;
  const StatusActionTile({
    super.key,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        width: 110,
        decoration: BoxDecoration(
          color: cs.secondaryContainer.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.outlineVariant),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 6,
          children: [
            Icon(action.icon, color: cs.primary, size: 22),
            Text(
              action.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: cs.onSecondaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
