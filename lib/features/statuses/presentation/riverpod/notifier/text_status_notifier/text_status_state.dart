import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_status_state.freezed.dart';

@freezed
sealed class TextStatusState with _$TextStatusState {
  const factory TextStatusState({
    @Default(Colors.blue) Color backgroundColor,
    Color? previewColor,
    @Default(false) bool showColorPicker,
    @Default('') String text,
  }) = _TextStatusState;
}
