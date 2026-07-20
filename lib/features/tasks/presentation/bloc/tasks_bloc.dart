import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/features/tasks/domain/usecase/gettasksusecase.dart';
import 'package:test2/features/tasks/domain/usecase/tog_task_usecase_status.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_data.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_event.dart';

class TasksBloc extends BaseBloc<TasksEvent, TasksData>{
  final GetTasksUsecase getTasksUsecase;
  final TogTaskUsecaseStatus togTaskUsecaseStatus;

  TasksBloc({
    required this.getTasksUsecase,
    required this.togTaskUsecaseStatus
  }){
    on<GetTasksEvent>(_onGetTasks);
    on<RefreshTasksEvent>(_onRefTasks);
    on<ChangePageEvent>(_onChangePage);
    on<TogStatusEvent>(_onTogTaskStatus);
  }

  Future<void> _onGetTasks(
    GetTasksEvent event,
    Emitter<BaseState<TasksData>> emit,
  )async{
    emit(const LoadingState());
    final result = await getTasksUsecase();
    result.fold(
      (failure) => emit(ErrorState(failure)),
      (tasks) => emit(LoadedState(TasksData(tasks: tasks, currentPage: 0))),
    );
  }

  Future<void> _onRefTasks(
    RefreshTasksEvent event,
    Emitter<BaseState<TasksData>> emit,
  )async{
    final currentData = _currentData;
    emit(LoadingState(previosData: currentData));
    final result = await getTasksUsecase();
    result.fold(
    (failure) => emit(ErrorState(failure, previosData: currentData)),
    (tasks) => emit(LoadedState(TasksData(currentPage: 0, tasks: tasks))),
    );
  }

  void _onChangePage(
    ChangePageEvent event,
    Emitter<BaseState<TasksData>> emit
 ){
  final currentData = _currentData;
  if (currentData == null)return;
  emit(LoadedState(currentData.copyWith(currentPage: event.page)));
 }

 Future<void> _onTogTaskStatus(
  TogStatusEvent event,
  Emitter<BaseState<TasksData>> emit
 )async{
  final currentData = _currentData;
  if(currentData == null) return;

  emit(LoadedState(currentData.copyWith(updatingTaskId: event.taskId)));

  final result = await togTaskUsecaseStatus(
    TogTaskUsecaseStatusParms(taskId: event.taskId, completed: event.completed),
  );
  result.fold(
    (failure) => emit(ErrorState(failure, previosData: currentData)),
    (updatedTask) {
      final updatedList = currentData.tasks
        .map((t)=> t.id == updatedTask.id ? updatedTask : t)
        .toList();
    emit(LoadedState(
      currentData.copyWith(tasks: updatedList, clearUpdatingTaskId: true),
    ));
    }
  );
 }

 TasksData? get _currentData{
  final s = state;
  if(s is LoadedState<TasksData>) return s.data;
  if(s is LoadingState<TasksData>) return s.previosData;
  if(s is ErrorState<TasksData>) return s.previosData;
  return null;
 }
}