/// Message delivery status.
///
/// [sending] and [failed] are LOCAL-ONLY states — they exist only in
/// ObjectBox to represent optimistic UI state before the server confirms.
/// They must NEVER be written to the Supabase message_status table.
///
/// Server states: sent → delivered → read
/// Client states: sending → (sent | failed)
enum MessageStatusType {
  sending, // local only — message is in flight
  sent, // server confirmed insert
  delivered, // recipient device received it
  read, // recipient opened the room
  failed; // local only — send failed, can retry

  // ── Parsing ──────────────────────────────────────────────────────────────

  /// Use for values coming FROM the server.
  /// Server will never send 'sending' or 'failed' — throws if it does.
  static MessageStatusType fromString(String value) =>
      MessageStatusType.values.firstWhere(
        (e) => e.name == value,
        orElse: () => throw ArgumentError('Unknown MessageStatusType: $value'),
      );

  /// Use for values coming FROM ObjectBox (local cache).
  /// Falls back to [failed] if the stored value is unrecognised.
  static MessageStatusType fromLocal(String value) =>
      MessageStatusType.values.firstWhere(
        (e) => e.name == value,
        orElse: () => MessageStatusType.failed,
      );

  // ── Helpers ───────────────────────────────────────────────────────────────

  /// Whether this status lives only on the client.
  bool get isLocalOnly => this == sending || this == failed;

  /// Whether this status should be persisted to the server.
  bool get isServerState => !isLocalOnly;

  /// Progress ordering for server states: sent < delivered < read.
  /// [sending] and [failed] are excluded from ordering — comparing them
  /// against server states is a logic error.
  bool operator >(MessageStatusType other) {
    assert(
      isServerState && other.isServerState,
      'Cannot compare local-only status: $this vs $other',
    );
    return index > other.index;
  }

  bool operator <(MessageStatusType other) {
    assert(
      isServerState && other.isServerState,
      'Cannot compare local-only status: $this vs $other',
    );
    return index < other.index;
  }
}
