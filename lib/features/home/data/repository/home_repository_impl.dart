import 'package:ftfl_practical_demo/features/home/data/datasource/home_remote_datasource.dart';
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';
import 'package:ftfl_practical_demo/features/home/domain/repository/home_repository.dart';


class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource remoteDatasource;

  HomeRepositoryImpl(
    this.remoteDatasource,
  );

  @override
  Future<List<UserEntity>> getUsers() async {
    return await remoteDatasource.getUsers();
  }
}