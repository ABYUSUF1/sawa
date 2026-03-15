import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:photo_manager/photo_manager.dart';

part 'add_status_state.freezed.dart';

@freezed
sealed class AddStatusState with _$AddStatusState {
  const factory AddStatusState({
    @Default([]) List<AssetPathEntity> albums,
    AssetPathEntity? selectedAlbum,
    @Default([]) List<AssetEntity> assets,
    @Default([]) List<AssetEntity> selectedAssets,
    @Default(false) bool isMultiSelectMode,
    @Default(false) bool isLoadingAlbums,
    @Default(false) bool isLoadingAssets,
    @Default(true) bool hasMore,
    @Default(0) int currentPage,
    String? error,
  }) = _AddStatusState;

  const AddStatusState._();

  bool isSelected(AssetEntity asset) =>
      selectedAssets.any((a) => a.id == asset.id);

  /// 1-based order badge (0 = not selected)
  int selectionIndex(AssetEntity asset) =>
      selectedAssets.indexWhere((a) => a.id == asset.id) + 1;
}
