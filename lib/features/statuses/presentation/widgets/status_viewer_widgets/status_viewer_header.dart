import 'package:flutter/material.dart';

class StatusViewerHeader extends StatelessWidget {
  final String name;
  final String? profileImage;
  final String timeAgo;
  final bool isOwnStatus;
  final VoidCallback onClose;

  const StatusViewerHeader({
    super.key,
    required this.name,
    required this.timeAgo,
    required this.isOwnStatus,
    required this.onClose,
    this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Avatar
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white24,
          backgroundImage: profileImage != null
              ? NetworkImage(profileImage!)
              : null,
          child: profileImage == null
              ? Text(
                  name.isNotEmpty ? name[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 10),

        // Name + time
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isOwnStatus ? 'My Status' : name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                timeAgo,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),

        // Close
        IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: onClose,
        ),
      ],
    );
  }
}
