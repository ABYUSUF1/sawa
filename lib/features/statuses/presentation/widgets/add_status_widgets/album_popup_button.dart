import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import '../../riverpod/notifier/add_status_notifier/add_status_notifier.dart';
import '../../riverpod/notifier/add_status_notifier/add_status_state.dart';

class AlbumPopupButton extends StatelessWidget {
  final AddStatusState state;
  final AddStatusNotifier notifier;
  const AlbumPopupButton({
    super.key,
    required this.state,
    required this.notifier,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final albumName = state.selectedAlbum?.name;
    final displayName = (albumName == null || albumName.isEmpty)
        ? 'All Photos'
        : albumName;

    return PopupMenuButton<AssetPathEntity>(
      onSelected: notifier.selectAlbum,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      offset: const Offset(0, 36),
      itemBuilder: (_) => state.albums.map((album) {
        final isSelected = state.selectedAlbum?.id == album.id;
        final name = album.name.isEmpty ? 'All Photos' : album.name;
        return PopupMenuItem<AssetPathEntity>(
          value: album,
          child: Row(
            children: [
              if (isSelected)
                Icon(Icons.check_rounded, size: 18, color: cs.primary)
              else
                const SizedBox(width: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            displayName,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 2),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: cs.onSurface,
          ),
        ],
      ),
    );
  }
}
