part of 'user_bloc.dart';

class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

class InitilizeUser extends UserEvent {
  const InitilizeUser();
}

class CreateUser extends UserEvent {
  final UserModel user;
  const CreateUser(this.user);

  @override
  List<Object> get props => [user];
}

class Updateuser extends UserEvent {
  final int id;
  final UserModel user;

  const Updateuser(this.id, this.user);

  @override
  List<Object> get props => [id, user];
}

class DeleteUser extends UserEvent {
  final int id;

  const DeleteUser(this.id);

  @override
  List<Object> get props => [id];
}
