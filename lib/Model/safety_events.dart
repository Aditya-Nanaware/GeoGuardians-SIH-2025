class SafetyEvent {
  final String id;
  final String type;
  final String message;
  final DateTime timestamp;
  final String hash;

  SafetyEvent({
    required this.id,
    required this.type,
    required this.message,
    required this.timestamp,
    required this.hash,
  });
}
