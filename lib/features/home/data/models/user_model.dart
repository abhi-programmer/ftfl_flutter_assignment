
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.firstName,
    required super.lastName,
    required super.age,
    required super.image,
    required super.city,
    required super.state,
    required super.country,
    required super.gender,
    required super.email,
    required super.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json["name"]["first"],
      lastName: json["name"]["last"],
      age: json["dob"]["age"],
      image: json["picture"]["large"],
      city: json["location"]["city"],
      state: json["location"]["state"],
      country: json["location"]["country"],
      gender: json["gender"],
      email: json["email"],
      phone: json["phone"],
    );
  }
}