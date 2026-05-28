import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class ChangeGraphTab extends DashboardEvent {
  final String activeTab;

  const ChangeGraphTab(this.activeTab);

  @override
  List<Object?> get props => [activeTab];
}
