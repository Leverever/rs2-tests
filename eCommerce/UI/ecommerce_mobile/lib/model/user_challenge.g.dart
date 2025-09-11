// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_challenge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserChallenge _$UserChallengeFromJson(Map<String, dynamic> json) =>
    UserChallenge(
      (json['id'] as num).toInt(),
      (json['userId'] as num).toInt(),
      (json['challengeId'] as num).toInt(),
      json['challenge'] == null
          ? null
          : Challenge.fromJson(json['challenge'] as Map<String, dynamic>),
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      (json['progress'] as num).toInt(),
      DateTime.parse(json['acceptedDate'] as String),
      $enumDecode(_$ChallengeStatusEnumMap, json['status']),
      json['rewardTitle'] as String?,
      json['rewardType'] as String?,
    );

Map<String, dynamic> _$UserChallengeToJson(UserChallenge instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'challengeId': instance.challengeId,
      'challenge': instance.challenge,
      'user': instance.user,
      'progress': instance.progress,
      'acceptedDate': instance.acceptedDate.toIso8601String(),
      'status': _$ChallengeStatusEnumMap[instance.status]!,
      'rewardTitle': instance.rewardTitle,
      'rewardType': instance.rewardType,
    };

const _$ChallengeStatusEnumMap = {
  ChallengeStatus.Accepted: 0,
  ChallengeStatus.InProgress: 1,
  ChallengeStatus.Finished: 2,
  ChallengeStatus.Quit: 3,
};
