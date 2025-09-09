import 'package:logger/logger.dart';
import 'package:testcrud/src/common/models/user_model.dart';

import 'package:testcrud/src/users/repo/user_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepo _respository;
  final log = Logger();

  UserBloc({required UserRepo repository})
    : _respository = repository,
      super(UserState.initial) {
    on<InitilizeUser>(_onInitilizeUser);
    on<CreateUser>(_onCreateUser);
    on<Updateuser>(_onUpdateUser);
    on<DeleteUser>(_onDeleteUser);
  }

  Future<void> _onInitilizeUser(
    InitilizeUser event,
    Emitter<UserState> emit,
  ) async {
    try {
      log.d("UserBloc:::onInitlizeUserToState::event $event");
      emit(state.copyWith(status: () => UserStatus.loading));
      final userData = await _respository.fetchUsers();
      emit(
        state.copyWith(status: () => UserStatus.succes, users: () => userData),
      );
    } catch (error) {
      log.e("UserBloc:::onInitlizeUserToState::error $error");
      emit(
        state.copyWith(
          status: () => UserStatus.failure,
          message: () => state.message.toString(),
        ),
      );
    }
  }

  Future<void> _onCreateUser(CreateUser event, Emitter<UserState> emit) async {
    try {
      log.d("UserBloc:::onCreateUserToState::event $event");
      final newUser = await _respository.createUser(event.user);
      final updatedUser = List<UserModel>.from(state.users)..add(newUser);
      emit(
        state.copyWith(
          status: () => UserStatus.succes,
          users: () => updatedUser,
        ),
      );
    } catch (error) {
      log.e("UserBloc:::onCreateUserToState::error $error");
      emit(
        state.copyWith(
          status: () => UserStatus.failure,
          message: () => state.message.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateUser(Updateuser event, Emitter<UserState> emit) async {
    try {
      log.d("UserBloc:::onUpdateUserToState::event $event");
      final updateUser = await _respository.updateUser(event.id, event.user);
      final updatedUser = state.users.map((u) {
        return u.id == event.id ? updateUser : u;
      }).toList();
      emit(
        state.copyWith(
          status: () => UserStatus.succes,
          users: () => updatedUser,
        ),
      );
    } catch (error) {
      log.e("UserBloc:::onUpdateUserToState::error: $error");
      emit(
        state.copyWith(
          status: () => UserStatus.failure,
          message: () => state.message.toString(),
        ),
      );
    }
  }

  Future<void> _onDeleteUser(DeleteUser event, Emitter<UserState> emit) async {
    try {
      log.d("UserBloc:::onDeleteUserToState:: $event");
      await _respository.deleteUser(event.id);
      final updatedUser = state.users.where((u) => u.id != event.id).toList();
      emit(
        state.copyWith(
          status: () => UserStatus.succes,
          users: () => updatedUser,
        ),
      );
    } catch (error) {
      log.d("UserBloc:::onDeleteUser::error $error");
      emit(
        state.copyWith(
          status: () => UserStatus.failure,
          message: () => state.message.toString(),
        ),
      );
    }
  }
}
