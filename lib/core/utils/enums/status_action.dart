// ─────────────────────────────────────────────────────────────────────────────
// StatusAction enum
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

enum StatusAction {
  camera,
  text,
  music,
  voice,
  aiImage;

  String get label => switch (this) {
    StatusAction.camera => 'Camera',
    StatusAction.text => 'Text',
    StatusAction.music => 'Music',
    StatusAction.voice => 'Voice',
    StatusAction.aiImage => 'AI Image',
  };

  IconData get icon => switch (this) {
    StatusAction.camera => IconsaxPlusLinear.camera,
    StatusAction.text => IconsaxPlusLinear.text,
    StatusAction.music => IconsaxPlusLinear.music,
    StatusAction.voice => IconsaxPlusLinear.microphone_2,
    StatusAction.aiImage => IconsaxPlusLinear.magic_star,
  };
}
