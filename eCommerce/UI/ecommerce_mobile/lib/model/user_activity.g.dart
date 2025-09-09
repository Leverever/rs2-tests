// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserActivity _$UserActivityFromJson(Map<String, dynamic> json) => UserActivity(
      $enumDecode(_$ActivityStatusEnumMap, json['status']),
      (json['id'] as num).toInt(),
      (json['userId'] as num).toInt(),
      (json['activityId'] as num).toInt(),
      json['activity'] == null
          ? null
          : Activity.fromJson(json['activity'] as Map<String, dynamic>),
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      json['rewardedAt'] == null
          ? null
          : DateTime.parse(json['rewardedAt'] as String),
      DateTime.parse(json['dateAssigned'] as String),
      json['note'] as String,
      json['rewardTitle'] as String,
      (json['numberOfPoints'] as num).toInt(),
    );

Map<String, dynamic> _$UserActivityToJson(UserActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'activityId': instance.activityId,
      'activity': instance.activity,
      'user': instance.user,
      'rewardedAt': instance.rewardedAt?.toIso8601String(),
      'dateAssigned': instance.dateAssigned.toIso8601String(),
      'note': instance.note,
      'status': _$ActivityStatusEnumMap[instance.status]!,
      'rewardTitle': instance.rewardTitle,
      'numberOfPoints': instance.numberOfPoints,
    };

const _$ActivityStatusEnumMap = {
  ActivityStatus.Assigned: 0,
  ActivityStatus.InProgress: 1,
  ActivityStatus.Completed: 2,
  ActivityStatus.Cancelled: 3,
};
