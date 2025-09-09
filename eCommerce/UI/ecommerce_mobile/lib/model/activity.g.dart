// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Activity _$ActivityFromJson(Map<String, dynamic> json) => Activity(
      (json['id'] as num).toInt(),
      json['name'] as String,
      DateTime.parse(json['dueDate'] as String),
      json['description'] as String,
    );

Map<String, dynamic> _$ActivityToJson(Activity instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'dueDate': instance.dueDate.toIso8601String(),
      'description': instance.description,
    };
