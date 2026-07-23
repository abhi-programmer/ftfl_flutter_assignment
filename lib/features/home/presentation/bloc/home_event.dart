import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class GetUsersEvent extends HomeEvent {
  const GetUsersEvent();
}

class RefreshUsersEvent extends HomeEvent {
  const RefreshUsersEvent();
}