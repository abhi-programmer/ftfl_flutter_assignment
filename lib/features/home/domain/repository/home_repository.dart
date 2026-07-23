
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';

abstract class HomeRepository {
  Future<List<UserEntity>> getUsers();
}