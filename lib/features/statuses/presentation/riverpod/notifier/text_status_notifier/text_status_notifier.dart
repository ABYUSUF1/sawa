import 'package:flutter/material.dart';
import 'package:riverpod/legacy.dart';
import 'text_status_state.dart';

class TextStatusNotifier extends StateNotifier<TextStatusState> {
  // Must match the first entry in [colors] so the picker always has a default selection
  static const _defaultColor = Color(0xFF1565C0);

  TextStatusNotifier()
    : super(const TextStatusState(backgroundColor: _defaultColor));

  /// Curated background color palette
  final List<Color> colors = const [
    Color(0xFF1565C0), // deep blue
    Color(0xFF2E7D32), // forest green
    Color(0xFFAD1457), // deep pink
    Color(0xFF6A1B9A), // deep purple
    Color(0xFFBF360C), // deep orange
    Color(0xFF00695C), // dark teal
    Color(0xFF283593), // indigo
    Color(0xFF558B2F), // olive green
    Color(0xFF4527A0), // violet
    Color(0xFF00838F), // cyan
    Color(0xFFE65100), // burnt orange
    Color(0xFF37474F), // blue grey
  ];

  /// Toggle the color picker open/closed.
  /// When opening, pre-select the current background so the user sees
  /// which color is active.
  void toggleColorPicker() {
    if (state.showColorPicker) {
      // Closing — treat like cancel (discard preview)
      state = state.copyWith(previewColor: null, showColorPicker: false);
    } else {
      state = state.copyWith(
        showColorPicker: true,
        previewColor: state.backgroundColor, // highlight current color
      );
    }
  }

  /// Live-preview a color while the picker is open.
  void previewColor(Color c) {
    state = state.copyWith(previewColor: c);
  }

  /// Confirm the previewed color as the new background.
  void confirmColor() {
    state = state.copyWith(
      backgroundColor: state.previewColor ?? state.backgroundColor,
      previewColor: null,
      showColorPicker: false,
    );
  }

  /// Discard the preview and close the picker.
  void cancelColor() {
    state = state.copyWith(previewColor: null, showColorPicker: false);
  }

  /// Update the status text.
  void updateText(String value) {
    state = state.copyWith(text: value);
  }
}

final textStatusProvider =
    StateNotifierProvider<TextStatusNotifier, TextStatusState>(
      (ref) => TextStatusNotifier(),
    );
