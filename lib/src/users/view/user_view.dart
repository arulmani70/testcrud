import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:testcrud/src/users/bloc/user_bloc.dart';

import 'package:testcrud/src/users/repo/user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserView extends StatefulWidget {
  const UserView({super.key});

  @override
  State<UserView> createState() => _UserViewState();
}

class _UserViewState extends State<UserView> {
  final log = Logger();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          UserBloc(repository: UserRepo())..add(InitilizeUser()),
      child: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          final users = state.users;
          log.d("usersList :: $users");
          return Scaffold(
            appBar: AppBar(title: Text("Test Crud")),
            body: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text("User List"),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        if (state.status == UserStatus.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state.status == UserStatus.failure) {
                          return Center(child: Text("Error: ${state.message}"));
                        } else if (users.isEmpty) {
                          return const Center(child: Text("No Users found"));
                        }

                        log.d("users :: ${users.length}");
                        return ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            final user = users[index];
                            return Card(
                              child: ListTile(
                                title: Text(user.name),
                                subtitle: Text(user.email),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit),
                                      onPressed: () {
                                        final updated = user.copyWith(
                                          name: "${user.name} updated",
                                        );
                                        context.read<UserBloc>().add(
                                          Updateuser(user.id, updated),
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete),
                                      onPressed: () {
                                        context.read<UserBloc>().add(
                                          DeleteUser(user.id),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
