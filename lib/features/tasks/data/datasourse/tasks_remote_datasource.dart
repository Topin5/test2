import 'package:test2/core/error/exceptions.dart';
import 'package:test2/core/network/api_client.dart';
import 'package:test2/features/tasks/data/models/taska_model.dart';

abstract class TasksRemoteDatasource {
  Future<List<TasksModel>> getAllTasks();
}

class TasksRemoteDatasourceImpl implements TasksRemoteDatasource{
  final ApiClient apiClient;
  TasksRemoteDatasourceImpl(this.apiClient);

  @override
  Future<List<TasksModel>> getAllTasks()async{
    try{
      final response = await apiClient.get('/todos');
      final List<dynamic> data = response.data as List<dynamic>;
      return data
        .map((json) => TasksModel.fromJson(json as Map<String, dynamic>))
        .toList();
    }catch (e){
      throw ServerException(e.toString());
    }
  }
}