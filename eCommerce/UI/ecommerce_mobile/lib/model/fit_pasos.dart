
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fit_pasos.g.dart';

@JsonSerializable()
class FitPasos {
  int id;
  DateTime issuedAt;
  DateTime validUntil;
  bool isActive;
  int userId;
  User? user;

  FitPasos({required this.id, required this.issuedAt, required this.validUntil, this.isActive = false, required this.userId, this.user});

  factory FitPasos.fromJson(Map<String, dynamic> json) => _$FitPasosFromJson(json);
  Map<String, dynamic> toJson() => _$FitPasosToJson(this);
}