import 'package:equatable/equatable.dart';

sealed class WorkerEvent extends Equatable {
  const WorkerEvent();
  @override
  List<Object?> get props => [];
}
class GetWorkerEvent extends WorkerEvent {
  final int organizationId;
  const GetWorkerEvent(this.organizationId);

  @override
  List<Object?> get props => [organizationId];
}