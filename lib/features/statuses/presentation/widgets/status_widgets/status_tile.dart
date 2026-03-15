import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'status_ring.dart';

class StatusTile extends StatelessWidget {
  final String name;
  final String time;
  final int totalStatus;
  final int viewedStatus;
  final VoidCallback onTap;
  final bool isMine;
  final String? profileImage;

  const StatusTile({
    super.key,
    required this.name,
    required this.time,
    required this.onTap,
    this.totalStatus = 0,
    this.viewedStatus = 0,
    this.isMine = false,
    this.profileImage,
  });

  factory StatusTile.myStatus({
    required VoidCallback onTap,
    int totalStatus = 0,
    int viewedStatus = 0,
    String? profileImage,
  }) {
    return StatusTile(
      name: 'My Status',
      time: totalStatus > 0
          ? 'Tap to view your status'
          : 'Tap to add status update',
      isMine: true,
      onTap: onTap,
      totalStatus: totalStatus,
      viewedStatus: viewedStatus,
      profileImage: profileImage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      leading: Stack(
        children: [
          StatusRing(
            total: isMine ? 0 : totalStatus,
            viewed: viewedStatus,
            child: Padding(
              padding: EdgeInsets.all(totalStatus > 0 ? 3.0 : 0.0),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: colors.surfaceContainerHighest,
                backgroundImage: profileImage != null
                    ? NetworkImage(profileImage!)
                    : null,
                child: profileImage == null
                    ? const Icon(IconsaxPlusLinear.user)
                    : null,
              ),
            ),
          ),
          if (isMine)
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.surface, width: 2),
                ),
                child: const Icon(
                  IconsaxPlusLinear.add,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(time),
    );
  }
}
