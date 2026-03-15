import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_picker_state.freezed.dart';

@freezed
sealed class MediaPickerState with _$MediaPickerState {
  const factory MediaPickerState({
    @Default(false) bool isLoading,
    @Default([]) List<File> pickedFiles,
    String? error,
  }) = _MediaPickerState;
}