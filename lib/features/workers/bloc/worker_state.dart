import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/workers/data/worker_member_model.dart';

class WorkerState extends Equatable {
  final String? error;
  final bool isLoading;
  final List<WorkerMemberModel> workers;
  const WorkerState({
    this.error,
    this.isLoading = false,
    this.workers = const [],
  });

  WorkerState copyWith({
    bool? isLoading,
    bool? isOrganizationsLoading,
    List<WorkerMemberModel>? workers,
    String? error,
  }) {
    return WorkerState(
      isLoading: isLoading ?? this.isLoading,
      workers: workers ?? this.workers,
      error: error,
    );
  }

  @override
  List<Object?> get props => [error, isLoading, workers];
}
