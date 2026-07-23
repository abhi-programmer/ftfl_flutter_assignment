import 'package:equatable/equatable.dart';
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';


abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<UserEntity> users;

  const HomeLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}