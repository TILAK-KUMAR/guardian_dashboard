
import 'event_model.dart';

class EventsResponseModel {
  final int total;
  final int limit;
  final int offset;
  final List<EventModel> events;

  const EventsResponseModel({
    required this.total,
    required this.limit,
    required this.offset,
    required this.events,
  });

  factory EventsResponseModel.fromJson(Map<String, dynamic> json) {
    final rawEvents = json['events'];

    return EventsResponseModel(
      total: (json['total'] as num?)?.toInt() ?? 0,
      limit: (json['limit'] as num?)?.toInt() ?? 20,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
      events: rawEvents is List
          ? rawEvents
          .whereType<Map>()
          .map(
            (event) => EventModel.fromJson(
          Map<String, dynamic>.from(event),
        ),
      )
          .toList()
          : const [],
    );
  }
}
