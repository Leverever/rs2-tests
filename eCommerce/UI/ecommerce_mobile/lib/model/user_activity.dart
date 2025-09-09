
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
  Cancelled,
}

@JsonSerializable()
class UserActivity {
  int id;
  int activityId;
  Activity? activity;
  int userId;
  User? user;
  ActivityStatus status;
  String note;
  int numberOfPoints;

  UserActivity(this.id, this.numberOfPoints, this.note, this.activity, this.activityId, this.user, this.userId, this.status);

  factory UserActivity.fromJson(Map<String, dynamic> json) => _$UserActivityFromJson(json);
  Map<String, dynamic> toJson() => _$UserActivityToJson(this);
}