import 'package:test2/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity{
  UserModel({
    required super.email,
    required super.token
  });
}