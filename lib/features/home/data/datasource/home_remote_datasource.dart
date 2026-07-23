
import 'package:ftfl_practical_demo/features/home/data/models/user_model.dart';

abstract class HomeRemoteDatasource {
  Future<List<UserModel>> getUsers();
}