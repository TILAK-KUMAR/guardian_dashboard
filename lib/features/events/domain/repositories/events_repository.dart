
import '../../data/models/events_response_model.dart';

abstract class EventsRepository {
  Future<EventsResponseModel> getEvents({
    int limit = 20,
    int offset = 0,
    String? eventType,
    String? environment,
  });
}
