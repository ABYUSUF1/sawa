import 'dart:async';
import 'dart:math';
import 'package:record/record.dart';

class AudioRecorderService {
  final AudioRecorder _recorder = AudioRecorder();

  StreamSubscription<Amplitude>? _ampSub;
  Timer? _durationTimer;

  final _amplitudeController = StreamController<double>.broadcast();
  Stream<double> get amplitudeStream => _amplitudeController.stream;

  final _durationController = StreamController<Duration>.broadcast();
  Stream<Duration> get durationStream => _durationController.stream;

  Duration _currentDuration = Duration.zero;
  final _random = Random();

  Future<bool> hasPermission() => _recorder.hasPermission();

  Future<void> start(String path) async {
    // Stop any previous recording safely
    await stop();

    await _recorder.start(const RecordConfig(), path: path);

    // Reset duration
    _currentDuration = Duration.zero;
    _durationController.add(_currentDuration);

    _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _currentDuration += const Duration(seconds: 1);
      _durationController.add(_currentDuration);
    });

    // 🔥 Amplitude stream
    _ampSub = _recorder.onAmplitudeChanged(const Duration(milliseconds: 60)).listen((
      amp,
    ) {
      double value = 0.0;

      if (amp.current.isFinite) {
        // 1. Define a realistic floor.
        // Anything quieter than -50dB is considered "total silence"
        const double minDb = -50.0;
        const double maxDb = 0.0;

        // 2. Normalize to 0..1 range based on the new floor
        // Use clamp to ensure we don't go below 0 or above 1
        double normalized = ((amp.current - minDb) / (maxDb - minDb)).clamp(
          0.0,
          1.0,
        );

        // 3. Apply a Power Curve (very important!)
        // Squaring the value makes low sounds much smaller and high sounds pop.
        // This keeps the "dots" flat unless you are actually speaking.
        value = pow(normalized, 2.0).toDouble();
      } else {
        // Truly infinite/error? Keep it flat.
        value = 0.0;
      }

      // Add a tiny bit of random jitter ONLY if you want the dots to dance slightly
      // Otherwise, just send the raw 0.0 for a perfect flat line.
      if (value < 0.01) {
        value = _random.nextDouble() * 0.01;
      }

      _amplitudeController.add(value);
      print("AMP: ${amp.current} -> Normalized: $value");
    });
  }

  Future<String?> stop() async {
    _ampSub?.cancel();
    _ampSub = null;

    _durationTimer?.cancel();
    _durationTimer = null;

    return await _recorder.stop();
  }

  Future<void> pause() => _recorder.pause();
  Future<void> resume() => _recorder.resume();

  Future<void> dispose() async {
    await _ampSub?.cancel();
    _durationTimer?.cancel();
    await _recorder.dispose();

    await _amplitudeController.close();
    await _durationController.close();
  }
}
