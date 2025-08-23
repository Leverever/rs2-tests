// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fit_pasos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FitPasos _$FitPasosFromJson(Map<String, dynamic> json) => FitPasos(
      id: (json['id'] as num).toInt(),
      issuedAt: DateTime.parse(json['issuedAt'] as String),
      validUntil: DateTime.parse(json['validUntil'] as String),
      isActive: json['isActive'] as bool? ?? false,
      userId: (json['userId'] as num).toInt(),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FitPasosToJson(FitPasos instance) => <String, dynamic>{
      'id': instance.id,
      'issuedAt': instance.issuedAt.toIso8601String(),
      'validUntil': instance.validUntil.toIso8601String(),
      'isActive': instance.isActive,
      'userId': instance.userId,
      'user': instance.user,
    };
