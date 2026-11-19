import '../../models/lumen_user.dart';

class UserDto {
  UserDto._();

  static LumenUser fromJson(Map<String, dynamic> json, {String? photoUrl}) {
    return LumenUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      phone: json['phone'],
      photoUrl: photoUrl ?? json['photoUrl'],
    );
  }

  static Map<String, dynamic> toJson(LumenUser user) {
    return {
      'id': user.id,
      'name': user.name,
      'email': user.email,
      'role': user.role,
      'phone': user.phone,
      'photoUrl': user.photoUrl,
    };
  }
}
