// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserActivity _$UserActivityFromJson(Map<String, dynamic> json) => UserActivity(
      (json['id'] as num).toInt(),
      (json['numberOfPoints'] as num).toInt(),
      json['note'] as String,
      json['activity'] == null
          ? null
          : Activity.fromJson(json['activity'] as Map<String, dynamic>),
      (json['activityId'] as num).toInt(),
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      (json['userId'] as num).toInt(),
      $enumDecode(_$ActivityStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$UserActivityToJson(UserActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'activityId': instance.activityId,
      'activity': instance.activity,
      'userId': instance.userId,
      'user': instance.user,
      'status': _$ActivityStatusEnumMap[instance.status]!,
      'note': instance.note,
      'numberOfPoints': instance.numberOfPoints,
    };

const _$ActivityStatusEnumMap = {
  ActivityStatus.Assigned: 0,
  ActivityStatus.InProgress: 1,
  ActivityStatus.Completed: 2,
  ActivityStatus.Cancelled: 3,
};
