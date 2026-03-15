import 'package:flutter_riverpod/legacy.dart';

/// Holds the current search query string.
/// Filtering is done in filteredChatListProvider — not duplicated here.
final chatSearchQueryProvider = StateProvider<String>((ref) => '');
