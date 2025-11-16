import 'package:flutter/foundation.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'package:uuid/uuid.dart';

class SafetyEventManager extends ChangeNotifier {
  final List<SafetyEvent> _events = [];

  List<SafetyEvent> get events => List.unmodifiable(_events);

  final _uuid = Uuid();

  // Add event; generates unique ID, timestamp and dummy hash for now
  void addEvent(SafetyEvent event, {required String type, required String message}) {
    final event = SafetyEvent(
      id: _uuid.v4(),
      type: type,
      message: message,
      timestamp: DateTime.now(),
      hash:
          'dummyhash${_events.length + 1}', // Replace with real blockchain hash
    );
    _events.insert(0, event);
    notifyListeners();
  }

  void clear() {
    _events.clear();
    notifyListeners();
  }
}
