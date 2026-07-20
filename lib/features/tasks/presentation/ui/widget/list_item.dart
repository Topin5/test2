import 'package:flutter/material.dart';
import 'package:test2/core/extensions/tasks_status_extencion.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';

class TaskListItem extends StatelessWidget{
  final TasksEntities task;
  final bool isUpdating;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;

  const TaskListItem({
    super.key,
    required this.isUpdating,
    required this.onTap,
    required this.onToggle,
    required this.task
  });
  
  @override
  Widget build(BuildContext context) {
    final status = task.completed.toTasksStatus;
    return Card(
      child: ListTile(
        onTap: onTap,
        title:  Text(task.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(status.title),
        trailing: isUpdating
            ?SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2),
            )
            : Checkbox(value: task.completed, 
              onChanged: (value)=> onToggle(value ?? false),),
        
      ),
    );
  }
}