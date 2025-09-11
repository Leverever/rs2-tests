import 'package:ecommerce_mobile/model/challenge.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'peer_challenge.g.dart';

enum PeerStatus {
  @JsonValue(0)
  Sent,
  @JsonValue(1)
  Accepted,
  @JsonValue(2)
  Denied,
  @JsonValue(3)
  Finished
}

@JsonSerializable()
class PeerChallenge {
  final int id;
  final int challengedId;
  final User? challenged;
  final int challengerId;
  final User? challenger;
  final int challengeId;
  final Challenge? challenge;
  final DateTime createdAt;
  final PeerStatus status;
  final String message;

  PeerChallenge(this.id, this.challengedId, this.challenged, this.challengerId, this.challenger, this.challengeId, this.challenge, this.createdAt, this.status, this.message);

  factory PeerChallenge.fromJson(Map<String, dynamic> json) =>
      _$PeerChallengeFromJson(json);

  Map<String, dynamic> toJson() => _$PeerChallengeToJson(this);
}
