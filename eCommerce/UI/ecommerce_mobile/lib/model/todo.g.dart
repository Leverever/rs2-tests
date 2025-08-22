// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ToDo _$ToDoFromJson(Map<String, dynamic> json) => ToDo(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? "",
      description: json['description'] as String? ?? "",
      realizationDate: DateTime.parse(json['realizationDate'] as String),
      userId: (json['userId'] as num).toInt(),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      status: $enumDecodeNullable(_$TodoStatusEnumMap, json['status']) ??
          TodoStatus.U_Toku,
    );

Map<String, dynamic> _$ToDoToJson(ToDo instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'realizationDate': instance.realizationDate.toIso8601String(),
      'userId': instance.userId,
      'user': instance.user,
      'status': _$TodoStatusEnumMap[instance.status]!,
    };

const _$TodoStatusEnumMap = {
  TodoStatus.U_Toku: 0,
  TodoStatus.Realizirana: 1,
  TodoStatus.Istekla: 2,
};
