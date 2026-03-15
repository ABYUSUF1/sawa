// This keeps track of the currently playing message ID
import 'package:flutter_riverpod/legacy.dart';

final activeAudioIdProvider = StateProvider<String?>((ref) => null);
