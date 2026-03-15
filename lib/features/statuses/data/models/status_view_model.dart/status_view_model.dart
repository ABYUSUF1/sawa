import 'package:freezed_annotation/freezed_annotation.dart';

part 'status_view_model.freezed.dart';
part 'status_view_model.g.dart';

// Maps one row from public.status_viewer_view.
// The view resolves contact_name and profile_image as flat columns —
// no nested users join needed. StatusViewerModel is no longer required.

@freezed
sealed class StatusViewModel with _$StatusViewModel {
  const factory StatusViewModel({
    required String statusId,
    required String viewerId,
    required DateTime viewedAt,

    // Resolved by the view — flat columns, no nested object
    String? contactName,
    String? profileImage,
  }) = _StatusViewModel;

  factory StatusViewModel.fromJson(Map<String, dynamic> json) =>
      _$StatusViewModelFromJson(json);
}
