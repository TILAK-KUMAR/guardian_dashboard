
import 'package:dio/dio.dart';

import '../../../../../core/network/api_client.dart';
import '../models/events_response_model.dart';

class EventsRemoteDataSource {
  final ApiClient apiClient;

  EventsRemoteDataSource(this.apiClient);

  Future<EventsResponseModel> getEvents({
    int limit = 20,
    int offset = 0,
    String? eventType,
    String? environment,
  }) async {
    try {
      final response = await apiClient.dio.get(
        '/api/v1/events',
        queryParameters: {
          'limit': limit,
          'offset': offset,
          if (eventType != null && eventType.isNotEmpty)
            'event_type': eventType,
          if (environment != null && environment.isNotEmpty)
            'environment': environment,
        },
      );

      return EventsResponseModel.fromJson(
        Map<String, dynamic>.from(response.data as Map),
      );
    } on DioException {
      rethrow;
    }
  }
}
