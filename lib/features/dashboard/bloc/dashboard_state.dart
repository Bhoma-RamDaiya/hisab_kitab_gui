import 'package:equatable/equatable.dart';

class DashboardState extends Equatable {
  final String activeTab;

  const DashboardState({required this.activeTab});

  factory DashboardState.initial() {
    return const DashboardState(activeTab: 'Revenue');
  }

  DashboardState copyWith({String? activeTab}) {
    return DashboardState(
      activeTab: activeTab ?? this.activeTab,
    );
  }

  @override
  List<Object?> get props => [activeTab];
}
