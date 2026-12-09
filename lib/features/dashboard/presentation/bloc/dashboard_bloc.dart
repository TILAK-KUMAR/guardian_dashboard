
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../events/domain/repositories/events_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final EventsRepository eventsRepository;

  DashboardBloc(this.eventsRepository) : super(DashboardInitial()) {
    on<DashboardLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(
      DashboardLoadRequested event,
      Emitter<DashboardState> emit,
      ) async {
    emit(DashboardLoading());

    try {
      final response = await eventsRepository.getEvents(
        limit: 100,
        offset: 0,
      );

      final eventTypeCounts = <String, int>{};
      final environmentCounts = <String, int>{};
      final countryCounts = <String, int>{};
      final deploymentCounts = <String, int>{};
      final dailyEventCounts = <String, int>{};

      for (final event in response.events) {
        final environment = event.environment ?? 'Unknown';
        final country = event.country ?? 'Unknown';
        final deployment = event.deployment ?? 'Unknown';

        environmentCounts.update(
          environment,
              (count) => count + 1,
          ifAbsent: () => 1,
        );

        countryCounts.update(
          country,
              (count) => count + 1,
          ifAbsent: () => 1,
        );

        deploymentCounts.update(
          deployment,
              (count) => count + 1,
          ifAbsent: () => 1,
        );

        eventTypeCounts.update(
          event.eventType,
              (count) => count + 1,
          ifAbsent: () => 1,
        );

        final timestamp = DateTime.tryParse(event.timestamp);

        if (timestamp != null) {
          final utcDate = timestamp.toUtc();
          final dateKey =
              '${utcDate.year.toString().padLeft(4, '0')}-'
              '${utcDate.month.toString().padLeft(2, '0')}-'
              '${utcDate.day.toString().padLeft(2, '0')}';

          dailyEventCounts.update(
            dateKey,
                (count) => count + 1,
            ifAbsent: () => 1,
          );
        }
      }

      emit(
        DashboardLoaded(
          totalEvents: response.total,
          recentEvents: response.events.take(10).toList(),
          eventTypeCounts: eventTypeCounts,
          environmentCounts: environmentCounts,
          countryCounts: countryCounts,
          deploymentCounts: deploymentCounts,
          dailyEventCounts: dailyEventCounts,
        ),
      );
    } catch (e) {
      emit(DashboardError('Failed to load dashboard: $e'));
    }
  }
}
