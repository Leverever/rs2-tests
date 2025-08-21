// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_tracker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoodTracker _$MoodTrackerFromJson(Map<String, dynamic> json) => MoodTracker(
      id: (json['id'] as num?)?.toInt() ?? 1,
      value: json['value'] as String? ?? "Sretan",
      description: json['description'] as String? ?? "",
      createdAt: DateTime.parse(json['createdAt'] as String),
      userId: (json['userId'] as num?)?.toInt() ?? 1,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MoodTrackerToJson(MoodTracker instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'description': instance.description,
      'createdAt': instance.createdAt.toIso8601String(),
      'userId': instance.userId,
      'user': instance.user,
    };
