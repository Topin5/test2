import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/core/extensions/tasks_status_extencion.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_data.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_event.dart';

class TaskDetailPage extends StatelessWidget {
  final TasksEntities task;
  final TasksBloc tasksBloc;
  const TaskDetailPage({super.key, required this.task, required this.tasksBloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: tasksBloc,
      child: Scaffold(
        appBar: AppBar(title: Text('детали задачи'),),
        body: BlocConsumer<TasksBloc, BaseState<TasksData>>(
          listenWhen: (previous, current) {
            return current is ErrorState<TasksData>;
          },
          listener: (context, state) {
            if(state is ErrorState<TasksData>){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.failure.message)));
            }
            
          },builder: (context, state) {
            TasksEntities currentTask = task;
            bool isUpdating = false;
            TasksData? data;
            if(state is LoadedState<TasksData>) data = state.data;
            if(state is LoadingState<TasksData>) data = state.previosData;
            if(state is ErrorState<TasksData>) data = state.previosData;

            if(data != null){
              currentTask = data.tasks.firstWhere(
                (t)=> t.id == task.id,
                orElse: ()=> task,
              );
              isUpdating = data.updatingTaskId == task.id;
            }
            final status = currentTask.completed.toTasksStatus;
            return Padding(padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(currentTask.title),
                SizedBox(height: 16),
                Row(children: [
                  Icon(status.isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_checked,
                        color: status.isCompleted ? Colors.green : Colors.grey),
                        SizedBox(width: 8),
                        Text(status.title)
                ],
                ),
                SizedBox(height: 8),
                Text('Id задачи: ${currentTask.id}'),
                Text('Id пользователя: ${currentTask.userId}'),
                Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isUpdating
                        ? null
                        : (){
                          context.read<TasksBloc>().add(TogStatusEvent(
                            completed: !currentTask.completed, 
                            taskId: currentTask.id));

                        },
                  icon: isUpdating
                    ?SizedBox(width: 18, height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white,),)
                    :Icon(status.isCompleted
                        ? Icons.undo
                        : Icons.check),     

                  label: Text(status.isCompleted
                    ? 'отметить как невыполненное'
                    : 'отметить как выполненное')),
                )
              ],
            ),);
          },
        )
      ),
    );
  }
}