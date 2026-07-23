import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_practical_demo/features/home/domain/usecases/get_users_usecase.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsersUseCase getUsersUseCase;

  HomeBloc({
    required this.getUsersUseCase,
  }) : super(const HomeInitial()) {
    on<GetUsersEvent>(_getUsers);
    on<RefreshUsersEvent>(_refreshUsers);
  }

  Future<void> _getUsers(
    GetUsersEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    try {
      final users = await getUsersUseCase();

      emit(HomeLoaded(users));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _refreshUsers(
    RefreshUsersEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final users = await getUsersUseCase();

      emit(HomeLoaded(users));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}