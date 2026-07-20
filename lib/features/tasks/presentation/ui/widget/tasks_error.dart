import 'package:flutter/material.dart';

class TasksErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const TasksErrorState({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error, size: 70, color: Colors.red,),
          SizedBox(height: 15),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(onPressed: onRetry, 
          icon: Icon(Icons.refresh),
          label: Text('повторить'))
        ],),),
    );
  }
}