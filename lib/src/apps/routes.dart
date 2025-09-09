import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:testcrud/src/apps/route_name.dart';
import 'package:testcrud/src/users/view/user_view.dart';

class Routes {
  GoRouter router = GoRouter(
    routes: [
      GoRoute(
        name: RouteName.splashscreen,
        path: "/users",
        builder: (BuildContext context, GoRouterState state) {
          return UserView();
        },
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      return "/users";
    },
  );
}
