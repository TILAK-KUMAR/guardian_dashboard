
import '../../../events/data/models/event_model.dart';

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final int totalEvents;
  final List<EventModel> recentEvents;
  final Map<String, int> eventTypeCounts;
  final Map<String, int> environmentCounts;
  final Map<String, int> countryCounts;
  final Map<String, int> deploymentCounts;
  final Map<String, int> dailyEventCounts;

  DashboardLoaded({
    required this.totalEvents,
    required this.recentEvents,
    required this.eventTypeCounts,
    required this.environmentCounts,
    required this.countryCounts,
    required this.deploymentCounts,
    required this.dailyEventCounts,
  });
}

class DashboardError extends DashboardState {
  final String message;

  DashboardError(this.message);
}
