import 'package:ftfl_practical_demo/core/network/api_client.dart';
import 'package:ftfl_practical_demo/features/home/data/models/user_model.dart';

import 'home_remote_datasource.dart';

class HomeRemoteDatasourceImpl implements HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasourceImpl(this.apiClient);

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await apiClient.get(
      "api/?results=20",
    );

    final List users = response["results"];

    return users
        .map(
          (e) => UserModel.fromJson(e),
        )
        .toList();
  }
}