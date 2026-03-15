import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/features/statuses/presentation/widgets/add_status_widgets/add_status_action_list.dart';
import '../../../../core/services/media_picker/media_picker_sheet.dart';
import '../../../../core/utils/enums/status_action.dart';
import '../riverpod/notifier/add_status_notifier/add_status_notifier.dart';
import '../riverpod/notifier/add_status_notifier/add_status_state.dart';
import '../widgets/add_status_widgets/album_popup_button.dart';
import '../widgets/add_status_widgets/media_assets_grid.dart';
import '../widgets/add_status_widgets/selected_assets_strip.dart';

class AddStatusView extends ConsumerWidget {
  const AddStatusView({super.key});

  void _onActionTap(BuildContext context, StatusAction action) {
    switch (action) {
      case StatusAction.camera:
        _openCamera(context);
        break;
      case StatusAction.text:
        context.pushNamed(AppRouteNames.textStatus);
        break;
      case StatusAction.music:
        break;
      case StatusAction.voice:
        break;
      case StatusAction.aiImage:
        break;
    }
  }

  Future<void> _openCamera(BuildContext context) async {
    final files = await MediaPickerSheet.show(context);
    if (files == null || files.isEmpty || !context.mounted) return;
    // Convert File paths to a single-item preview route
    context.pushNamed(AppRouteNames.statusPreview, extra: files);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    // ── Fine-grained selectors so each rebuild is scoped to what changed ──
    final isMultiSelectMode = ref.watch(
      addStatusNotifierProvider.select((s) => s.isMultiSelectMode),
    );
    final selectedCount = ref.watch(
      addStatusNotifierProvider.select((s) => s.selectedAssets.length),
    );
    final isLoadingAlbums = ref.watch(
      addStatusNotifierProvider.select((s) => s.isLoadingAlbums),
    );

    // Full state only passed to widgets that need the whole thing
    final state = ref.watch(addStatusNotifierProvider);
    final notifier = ref.read(addStatusNotifierProvider.notifier);

    ref.listen<AddStatusState>(addStatusNotifierProvider, (_, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: isMultiSelectMode
            ? Text('$selectedCount selected')
            : const Text('Add Status'),
        actions: [
          if (isMultiSelectMode)
            TextButton(
              onPressed: notifier.clearSelection,
              child: const Text('Cancel'),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, anim) =>
                SizeTransition(sizeFactor: anim, child: child),
            child: isMultiSelectMode
                ? const SizedBox.shrink()
                : AddStatusActionList(
                    key: const ValueKey('actionList'),
                    onTap: (action) => _onActionTap(context, action),
                  ),
          ),

          if (!isMultiSelectMode) const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: isLoadingAlbums
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: cs.primary,
                    ),
                  )
                : AlbumPopupButton(state: state, notifier: notifier),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: MediaAssetsGrid(
              state: state,
              notifier: notifier,
              onTap: (asset) => context.pushNamed(
                AppRouteNames.statusPreview,
                extra: [asset],
              ),
              onLongTap: notifier.longTapAsset,
              onToggle: notifier.toggleAsset,
            ),
          ),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, anim) => SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: anim,
                curve: Curves.easeOutCubic,
              ),
              axisAlignment: -1,
              child: child,
            ),
            child: isMultiSelectMode
                ? SelectedAssetsStrip(
                    key: const ValueKey('strip'),
                    assets: state.selectedAssets,
                    onRemove: notifier.toggleAsset,
                    onNext: () => context.pushNamed(
                      AppRouteNames.statusPreview,
                      extra: state.selectedAssets,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
