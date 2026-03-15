import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../views/calls_view.dart';

class CallTile extends StatelessWidget {
  final CallModel call;
  const CallTile({super.key, required this.call});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isMissed = call.type == CallType.missed;

    return ListTile(
      onTap: () {},
      leading: const CircleAvatar(
        radius: 24,
        child: Icon(IconsaxPlusLinear.user),
      ),
      title: Text(
        call.name,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isMissed ? colors.error : colors.onSurface,
        ),
      ),
      subtitle: Row(
        spacing: 8,
        children: [
          Icon(
            isMissed
                ? IconsaxPlusLinear.call_minus
                : IconsaxPlusLinear.call_received,
            color: isMissed ? colors.error : Colors.green,
            size: 14,
          ),
          Text(call.time),
        ],
      ),
      trailing: const Icon(IconsaxPlusLinear.call),
    );
  }
}
