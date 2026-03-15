import 'dart:async';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../../../core/services/recorder/audio_recorder_service.dart';
import 'conversation_input_state.dart';

class ConversationInputNotifier extends StateNotifier<ConversationInputState> {
  final AudioRecorderService recorder;

  // Internal tracking
  StreamSubscription? _amplitudeSub;
  StreamSubscription? _durationSub;
  final List<double> _rawAmplitudes = [];
  Duration _lastDuration = Duration.zero;

  ConversationInputNotifier({required this.recorder})
    : super(const ConversationInputState());

  // Exposed streams for the UI (RecordWaveWidget)
  Stream<double> get amplitudeStream => recorder.amplitudeStream;
  Stream<Duration> get durationStream => recorder.durationStream;

  // Getter for the final duration when stopping
  Duration get currentDuration => _lastDuration;

  Future<void> startRecording(String path) async {
    final hasPerm = await recorder.hasPermission();
    if (!hasPerm) return;

    _rawAmplitudes.clear();
    _lastDuration = Duration.zero;

    // Start listening to the amplitude to build the waveform
    _amplitudeSub = recorder.amplitudeStream.listen((amp) {
      _rawAmplitudes.add(amp);
    });

    // Track duration internally so we can pass it to metadata later
    _durationSub = recorder.durationStream.listen((duration) {
      _lastDuration = duration;
    });

    await recorder.start(path);
    state = state.copyWith(isRecording: true, showEmojiPicker: false);
  }

  /// Stops recording and returns a record containing the path and processed waveform
  Future<({String? path, List<double> waveform, Duration duration})>
  stopRecording() async {
    final path = await recorder.stop();

    // Clean up subscriptions
    await _amplitudeSub?.cancel();
    await _durationSub?.cancel();
    _amplitudeSub = null;
    _durationSub = null;

    // Process the waveform to exactly 48 bars (matches your UI)
    final processedWaveform = _downsample(_rawAmplitudes, 48);
    final finalDuration = _lastDuration;

    state = state.copyWith(isRecording: false);

    return (path: path, waveform: processedWaveform, duration: finalDuration);
  }

  /// Helper to convert thousands of raw samples into 48 visual bars
  List<double> _downsample(List<double> data, int targetPoints) {
    if (data.isEmpty) return List.filled(targetPoints, 0.1);

    final result = <double>[];
    final double bucketSize = data.length / targetPoints;

    for (int i = 0; i < targetPoints; i++) {
      final int start = (i * bucketSize).floor();
      final int end = ((i + 1) * bucketSize).floor();

      double maxAmp = 0.1;
      for (int j = start; j < end && j < data.length; j++) {
        if (data[j] > maxAmp) maxAmp = data[j];
      }
      result.add(maxAmp);
    }
    return result;
  }

  // --- UI Controls ---
  void updateText(String value) => state = state.copyWith(text: value);
  void clearText() => state = state.copyWith(text: '');
  void toggleEmoji() =>
      state = state.copyWith(showEmojiPicker: !state.showEmojiPicker);
  void hideEmoji() => state = state.copyWith(showEmojiPicker: false);

  @override
  void dispose() {
    _amplitudeSub?.cancel();
    _durationSub?.cancel();
    super.dispose();
  }
}
