import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/auth/data/models/user_model.dart';

part 'auth_response_model.g.dart';

@JsonSerializable()
class AuthResponseModel {
  final String? token;
  final UserModel? user;
  final bool? success;
  final String? message;
  
  const AuthResponseModel({
    this.token,
    this.user,
    this.success,
    this.message,
  });
  
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) => _$AuthResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}
