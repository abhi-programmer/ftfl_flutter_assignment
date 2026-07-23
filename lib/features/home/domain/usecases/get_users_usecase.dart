import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';
import 'package:ftfl_practical_demo/features/home/domain/repository/home_repository.dart';


class GetUsersUseCase {
  final HomeRepository repository;

  GetUsersUseCase(this.repository);

  Future<List<UserEntity>> call() async {
    return await repository.getUsers();
  }
}