import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:riverpod/legacy.dart';
import 'add_status_state.dart';

final addStatusNotifierProvider =
    StateNotifierProvider.autoDispose<AddStatusNotifier, AddStatusState>(
      (ref) => AddStatusNotifier()..init(),
    );

class AddStatusNotifier extends StateNotifier<AddStatusState> {
  static const _pageSize = 60;

  AddStatusNotifier() : super(const AddStatusState());

  // ─── Init ─────────────────────────────────────────────────────────────────

  Future<void> init() async {
    final permission = await PhotoManager.requestPermissionExtend();
    if (!mounted) return;

    if (!permission.isAuth) {
      state = state.copyWith(
        error: 'Gallery permission denied. Please allow access in Settings.',
      );
      return;
    }
    await _loadAlbums();
  }

  // ─── Albums ───────────────────────────────────────────────────────────────

  Future<void> _loadAlbums() async {
    state = state.copyWith(isLoadingAlbums: true, error: null);
    try {
      final albums = await PhotoManager.getAssetPathList(
        type: RequestType.common,
        filterOption: FilterOptionGroup(
          orders: [
            const OrderOption(type: OrderOptionType.updateDate, asc: false),
          ],
        ),
      );
      if (!mounted) return;
      state = state.copyWith(isLoadingAlbums: false, albums: albums);
      if (albums.isNotEmpty) await selectAlbum(albums.first);
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(isLoadingAlbums: false, error: e.toString());
    }
  }

  Future<void> selectAlbum(AssetPathEntity album) async {
    if (state.selectedAlbum?.id == album.id) return;
    state = state.copyWith(
      selectedAlbum: album,
      assets: [],
      currentPage: 0,
      hasMore: true,
      isLoadingAssets: true,
      error: null,
    );
    await _loadPage(0);
  }

  // ─── Assets / pagination ──────────────────────────────────────────────────

  Future<void> _loadPage(int page) async {
    final album = state.selectedAlbum;
    if (album == null) return;
    try {
      final newAssets = await album.getAssetListPaged(
        page: page,
        size: _pageSize,
      );
      if (!mounted) return;
      state = state.copyWith(
        isLoadingAssets: false,
        assets: page == 0 ? newAssets : [...state.assets, ...newAssets],
        currentPage: page,
        hasMore: newAssets.length == _pageSize,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(isLoadingAssets: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingAssets) return;
    state = state.copyWith(isLoadingAssets: true);
    await _loadPage(state.currentPage + 1);
  }

  // ─── Selection ────────────────────────────────────────────────────────────

  /// Long tap: enter multi-select mode and select the asset.
  void longTapAsset(AssetEntity asset) {
    final alreadySelected = state.isSelected(asset);
    final current = List<AssetEntity>.from(state.selectedAssets);
    if (!alreadySelected) current.add(asset);

    state = state.copyWith(isMultiSelectMode: true, selectedAssets: current);
  }

  /// Tap in multi-select mode: toggle the asset.
  /// Exits multi-select mode automatically when the last asset is deselected.
  void toggleAsset(AssetEntity asset) {
    final current = List<AssetEntity>.from(state.selectedAssets);
    final idx = current.indexWhere((a) => a.id == asset.id);
    if (idx >= 0) {
      current.removeAt(idx);
    } else {
      current.add(asset);
    }

    state = state.copyWith(
      selectedAssets: current,
      isMultiSelectMode: current.isNotEmpty,
    );
  }

  void clearSelection() {
    state = state.copyWith(selectedAssets: [], isMultiSelectMode: false);
  }
}
