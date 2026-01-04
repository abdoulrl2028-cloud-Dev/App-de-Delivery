import 'package:app_delivery/features/auth/domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required String id,
    required String name,
    required String email,
    String? phone,
    String? avatar,
    String? cpf,
    DateTime? createdAt,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
    avatar: avatar,
    cpf: cpf,
    createdAt: createdAt,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      avatar: json['avatar'],
      cpf: json['cpf'],
      createdAt: json['createdAt'] != null 
        ? DateTime.parse(json['createdAt']) 
        : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'cpf': cpf,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
