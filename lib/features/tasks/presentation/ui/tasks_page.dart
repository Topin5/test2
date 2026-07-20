import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/core/di/injection.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_data.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_event.dart';
import 'package:test2/features/tasks/presentation/ui/task_detail_page.dart';
import 'package:test2/features/tasks/presentation/ui/widget/list_item.dart';
import 'package:test2/features/tasks/presentation/ui/widget/pagination_control.dart';
import 'package:test2/features/tasks/presentation/ui/widget/tasks_empty.dart';
import 'package:test2/features/tasks/presentation/ui/widget/tasks_error.dart';

class TasksListPage extends StatelessWidget {
  const TasksListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TasksBloc>(
      create: (_)=> sl<TasksBloc>()..add(GetTasksEvent()),
      child: _TasksListView(),
      );
  }
}

class _TasksListView extends StatelessWidget {
  const _TasksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TasksHub'),
      ),
      body: BlocConsumer<TasksBloc, BaseState<TasksData>>(
        listener: (context, state) {
          if(state is ErrorState<TasksData> && state.previosData != null){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(state.failure.message),backgroundColor: Colors.red,));
          
          }
        },
        builder: (context, state) {
          if(state is InitialState<TasksData>||
          (state is LoadingState<TasksData> && state.previosData == null)){
          return  Center(child: CircularProgressIndicator());
          }
          
          if(state is ErrorState<TasksData> && state.previosData == null){
            return TasksErrorState(
              message: state.failure.message,
              onRetry: ()=> context.read<TasksBloc>().add(GetTasksEvent())
            );
          }
          final data = state is LoadedState<TasksData>
              ? state.data
              : state is LoadingState<TasksData>
                  ? state.previosData
                  : (state as ErrorState<TasksData>).previosData;
          if( data == null){
            return Center(child: CircularProgressIndicator());
          }        
          if(data.isEmpty){
            return TasksEmptyState();
          }
          final isRefreshing = state is LoadingState<TasksData>;

          return RefreshIndicator(
            onRefresh: ()async{
              context.read<TasksBloc>().add(RefreshTasksEvent());
              await context.read<TasksBloc>().stream.firstWhere(
                (s)=> s is! LoadingState,
              );
            },
            child: Column(
              children: [
                if(isRefreshing) LinearProgressIndicator(minHeight: 2),
                Expanded(child: ListView.separated(
                  padding: EdgeInsets.all(12),
                  itemCount: data.paginatedTasks.length,
                  separatorBuilder: (_, __)=> SizedBox(height: 8),
                  itemBuilder: (context, index){
                    final task = data.paginatedTasks[index];
                    final isUpdating = data.updatingTaskId == task.id;
                    return TaskListItem(
                      task: task,
                      isUpdating:isUpdating,
                      onTap: (){
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_)=> TaskDetailPage(
                              task:task,
                              tasksBloc: context.read<TasksBloc>(),
                            )
                            ),
                        );
                      },
                      onToggle: (value){
                        context.read<TasksBloc>().add(
                          TogStatusEvent(
                            completed: value, 
                            taskId: task.id
                          ),
                        );
                      }
                    );
                  }, 
                  )
                  ),
                  PaginationControl(),
              ],
            )
            );
        }
      )
    );
  }
}