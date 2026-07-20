import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';

class TasksModel extends TasksEntities{
  TasksModel({
    required super.completed,
    required super.id,
    required super.title,
    required super.userId
  });

  factory TasksModel.fromJson(Map<String, dynamic>json){
    return TasksModel(
      completed: json['completed'] as bool, 
      id: json['id'] as int, 
      title: json['title'] as String, 
      userId: json['userId']as int
      );
  }
  Map<String, dynamic> toJson(){
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'comleted': completed
    };
  }
  factory TasksModel.fromEntity(TasksEntities entity){
    return TasksModel(
      completed: entity.completed, 
      id: entity.id, 
      title: entity.title, 
      userId: entity.userId);
  }
}