import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String firstName;
  final String lastName;
  final int age;
  final String image;
  final String city;
  final String state;
  final String country;
  final String gender;
  final String email;
  final String phone;

  const UserEntity({
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.image,
    required this.city,
    required this.state,
    required this.country,
    required this.gender,
    required this.email,
    required this.phone,
  });

  String get fullName => "$firstName $lastName";

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        age,
        image,
        city,
        state,
        country,
        gender,
        email,
        phone,
      ];
}