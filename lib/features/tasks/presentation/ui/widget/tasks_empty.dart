import 'package:flutter/material.dart';

class TasksEmptyState extends StatelessWidget {
  const TasksEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox, size: 70,color: Theme.of(context).disabledColor,),
          SizedBox(height: 16),
          Text('задач пока нет', style:  Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}