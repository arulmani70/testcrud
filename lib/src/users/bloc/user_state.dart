part of 'user_bloc.dart';

enum UserStatus { initial, loading, succes, failure }

class UserState extends Equatable {
  final UserStatus status;
  final String message;
  final List<UserModel> users;

  const UserState({
    required this.status,
    required this.message,
    required this.users,
  });

  static const initial = UserState(
    status: UserStatus.initial,
    message: "",
    users: [],
  );

  UserState copyWith({
    UserStatus Function()? status,
    String Function()? message,
    List<UserModel> Function()? users,
  }) {
    return UserState(
      status: status != null ? status() : this.status,
      message: message != null ? message() : this.message,
      users: users != null ? users() : this.users,
    );
  }

  @override
  List<Object> get props => [status, message, users];
}
