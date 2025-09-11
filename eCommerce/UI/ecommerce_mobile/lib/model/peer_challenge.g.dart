// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'peer_challenge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PeerChallenge _$PeerChallengeFromJson(Map<String, dynamic> json) =>
    PeerChallenge(
      (json['id'] as num).toInt(),
      (json['challengedId'] as num).toInt(),
      json['challenged'] == null
          ? null
          : User.fromJson(json['challenged'] as Map<String, dynamic>),
      (json['challengerId'] as num).toInt(),
      json['challenger'] == null
          ? null
          : User.fromJson(json['challenger'] as Map<String, dynamic>),
      (json['challengeId'] as num).toInt(),
      json['challenge'] == null
          ? null
          : Challenge.fromJson(json['challenge'] as Map<String, dynamic>),
      DateTime.parse(json['createdAt'] as String),
      $enumDecode(_$PeerStatusEnumMap, json['status']),
      json['message'] as String,
    );

Map<String, dynamic> _$PeerChallengeToJson(PeerChallenge instance) =>
    <String, dynamic>{
      'id': instance.id,
      'challengedId': instance.challengedId,
      'challenged': instance.challenged,
      'challengerId': instance.challengerId,
      'challenger': instance.challenger,
      'challengeId': instance.challengeId,
      'challenge': instance.challenge,
      'createdAt': instance.createdAt.toIso8601String(),
      'status': _$PeerStatusEnumMap[instance.status]!,
      'message': instance.message,
    };

const _$PeerStatusEnumMap = {
  PeerStatus.Sent: 0,
  PeerStatus.Accepted: 1,
  PeerStatus.Denied: 2,
  PeerStatus.Finished: 3,
};
