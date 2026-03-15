// providers/audio_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/services/recorder/audio_recorder_service.dart';

final audioRecorderServiceProvider = Provider<AudioRecorderService>((ref) {
  final service = AudioRecorderService();
  ref.onDispose(service.dispose);
  return service;
});
