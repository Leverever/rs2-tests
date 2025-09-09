import 'package:ecommerce_mobile/model/activity.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_activity.g.dart';

enum ActivityStatus {
  @JsonValue(0)
  Assigned,
  @JsonValue(1)
  InProgress,
  @JsonValue(2)
  Completed,
  @JsonValue(3)
  Cancelled
}

@JsonSerializable()
class UserActivity {
  int id;
  int userId;
  int activityId;
  Activity? activity;
  User? user;
  DateTime? rewardedAt;
  DateTime dateAssigned;
  String note;
  ActivityStatus status;
  String rewardTitle;
  int numberOfPoints;

  UserActivity(
    this.status,
    this.id,
    this.userId,
    this.activityId,
    this.activity,
    this.user,
    this.rewardedAt,
    this.dateAssigned,
    this.note,
    this.rewardTitle,
    this.numberOfPoints,
  );

  factory UserActivity.fromJson(Map<String, dynamic> json) =>
      _$UserActivityFromJson(json);

  Map<String, dynamic> toJson() => _$UserActivityToJson(this);
}
