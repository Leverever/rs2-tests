import 'package:json_annotation/json_annotation.dart';

part 'challenge.g.dart';

enum ChallengeType {
  @JsonValue(0)
  Physical,
  @JsonValue(1)
  Educational,
  @JsonValue(2)
  Social
}

@JsonSerializable()
class Challenge {
  final int id;
  final String name;
  final ChallengeType type;

  Challenge(this.id, this.name, this.type);

  factory Challenge.fromJson(Map<String, dynamic> json) =>
      _$ChallengeFromJson(json);

  Map<String, dynamic> toJson() => _$ChallengeToJson(this);
}
