
import '../../data/datasources/events_remote_data_source.dart';
import '../../data/models/events_response_model.dart';
import '../../domain/repositories/events_repository.dart';


class EventsRepositoryImpl implements EventsRepository {
  final EventsRemoteDataSource remoteDataSource;

  EventsRepositoryImpl(this.remoteDataSource);

  @override
  Future<EventsResponseModel> getEvents({
    int limit = 20,
    int offset = 0,
    String? eventType,
    String? environment,
  }) {
    return remoteDataSource.getEvents(
      limit: limit,
      offset: offset,
      eventType: eventType,
      environment: environment,
    );
  }
}
