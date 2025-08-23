
import 'package:http/http.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  int id;
  String username;
  String firstName;
  String lastName;

  String get fullName => "$firstName $lastName";

  User({required this.id, this.username = "", this.firstName = "", this.lastName = ""});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}