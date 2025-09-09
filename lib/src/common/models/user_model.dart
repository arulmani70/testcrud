import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String name;
  final String email;

  const UserModel({required this.id, required this.name, required this.email});

  UserModel copyWith({int? id, String? name, String? email}) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) ?? 0 : 0,
      name: json['name'] ?? "", // 👈 null ah irundha empty string set pannidum
      email:
          json['email'] ?? "", // 👈 null ah irundha empty string set pannidum
    );
  }

  factory UserModel.empty() {
    return UserModel(id: 0, name: "", email: "");
  }

  Map<String, dynamic> toJson() => {"id": id, "name": name, "email": email};

  @override
  List<Object> get props => [id, name, email];
}
