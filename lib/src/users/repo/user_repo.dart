import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:testcrud/src/common/models/user_model.dart';

class UserRepo {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: "https://68316dc76205ab0d6c3c4157.mockapi.io/"),
  );
  final log = Logger();

  Future<List<UserModel>> fetchUsers() async {
    final response = await _dio.get("/users");
    final data = response.data as List;

    log.d("response:: ${data}");

    return data.map((e) => UserModel.fromJson(e['data'])).toList();
  }

  Future<UserModel> createUser(user) async {
    final response = await _dio.post("users", data: user.toJson());
    return UserModel.fromJson(response.data);
  }

  Future<UserModel> updateUser(int id, user) async {
    final Response = await _dio.put("/users/$id", data: user.toJson());
    return UserModel.fromJson(Response.data);
  }

  Future<void> deleteUser(int id) async {
    await _dio.delete("users/$id");
  }
}
