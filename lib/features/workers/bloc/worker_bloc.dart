import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_event.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_state.dart';
import 'package:hisab_kitab/features/workers/data/worker_member_model.dart';
import 'package:hisab_kitab/features/workers/data/worker_repository.dart';

class WorkerBloc extends Bloc<WorkerEvent, WorkerState> {
  final WorkerRepository _repository;
  WorkerBloc(this._repository) : super(const WorkerState()) {
    on<GetWorkerEvent>(_getWorkerList);
  }

  Future<void> _getWorkerList(GetWorkerEvent event, Emitter<WorkerState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final rawList = await _repository.getMembers(event.organizationId);
      final workers = rawList
          .map((e) => WorkerMemberModel.fromJson(e as Map<String, dynamic>))
          .toList();
      emit(state.copyWith(isLoading: false, workers: workers));
    } catch (e) {
      print(' Error in user get $e');
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}