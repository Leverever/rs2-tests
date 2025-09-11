// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Challenge _$ChallengeFromJson(Map<String, dynamic> json) => Challenge(
      (json['id'] as num).toInt(),
      json['name'] as String,
      $enumDecode(_$ChallengeTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$ChallengeToJson(Challenge instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$ChallengeTypeEnumMap[instance.type]!,
    };

const _$ChallengeTypeEnumMap = {
  ChallengeType.Physical: 0,
  ChallengeType.Educational: 1,
  ChallengeType.Social: 2,
};
