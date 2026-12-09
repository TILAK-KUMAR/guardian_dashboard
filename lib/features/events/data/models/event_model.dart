
class EventModel {
  final String eventId;
  final String sessionId;
  final String eventType;
  final String message;
  final String fingerprint;
  final String timestamp;
  final String? stackTrace;
  final String? environment;
  final String? country;
  final String? deployment;
  final String? receivedAt;
  final Map<String, dynamic>? device;
  final Map<String, dynamic>? app;
  final Map<String, dynamic>? network;
  final List<dynamic> breadcrumbs;

  const EventModel({
    required this.eventId,
    required this.sessionId,
    required this.eventType,
    required this.message,
    required this.fingerprint,
    required this.timestamp,
    this.stackTrace,
    this.environment,
    this.country,
    this.deployment,
    this.receivedAt,
    this.device,
    this.app,
    this.network,
    this.breadcrumbs = const [],
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      eventId: json['event_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      eventType: json['event_type']?.toString() ?? 'unknown',
      message: json['message']?.toString() ?? '',
      fingerprint: json['fingerprint']?.toString() ?? '',
      timestamp: json['timestamp']?.toString() ?? '',
      stackTrace: json['stack_trace']?.toString(),
      environment: json['environment']?.toString(),
      country: json['country']?.toString(),
      deployment: json['deployment']?.toString(),
      receivedAt: json['received_at']?.toString(),
      device: _mapOrNull(json['device']),
      app: _mapOrNull(json['app']),
      network: _mapOrNull(json['network']),
      breadcrumbs: json['breadcrumbs'] is List
          ? List<dynamic>.from(json['breadcrumbs'])
          : const [],
    );
  }

  static Map<String, dynamic>? _mapOrNull(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return null;
  }
}
