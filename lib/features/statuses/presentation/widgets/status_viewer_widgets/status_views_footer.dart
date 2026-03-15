import 'package:flutter/material.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';

/// Footer shown only for own statuses — displays who viewed this status.
class StatusViewsFooter extends StatelessWidget {
  final StatusEntity status;
  const StatusViewsFooter({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final views = status.views;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            const Icon(
              Icons.remove_red_eye_outlined,
              color: Colors.white70,
              size: 18,
            ),
            const SizedBox(width: 6),
            Text(
              '${views.length} ${views.length == 1 ? 'view' : 'views'}',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            if (views.isNotEmpty) ...[
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  views.map((v) => v.contactName ?? 'Unknown').join(', '),
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
