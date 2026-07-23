import '../models/user_model.dart';

abstract class HomeRemoteDatasource {
  Future<List<UserModel>> getUsers();
}