import '../entities/user_entity.dart';

abstract class HomeRepository {
  Future<List<UserEntity>> getUsers();
}