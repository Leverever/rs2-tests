import 'package:ecommerce_mobile/model/challenge.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_challenge.g.dart';

enum ChallengeStatus { @JsonValue(0)Accepted, @JsonValue(1)InProgress, @JsonValue(2)Finished, @JsonValue(3)Quit }

@JsonSerializable()
class UserChallenge {
  final int id;
  final int userId;
  final int challengeId;
  final Challenge? challenge;
  final User? user;
  final int progress;
  final DateTime acceptedDate;
  final ChallengeStatus status;
  final String? rewardTitle;
  final String? rewardType;

  UserChallenge(this.id, this.userId, this.challengeId, this.challenge, this.user, this.progress, this.acceptedDate, this.status, this.rewardTitle, this.rewardType);

  factory UserChallenge.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeFromJson(json);

  Map<String, dynamic> toJson() => _$UserChallengeToJson(this);
}
