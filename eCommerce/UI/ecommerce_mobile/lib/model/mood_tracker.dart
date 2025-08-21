import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mood_tracker.g.dart';

@JsonSerializable()
class MoodTracker {
  int id;
  String value;
  String description;
  DateTime createdAt;
  int userId;
  User user;

  MoodTracker({this.id=1, this.value="Sretan", this.description="", required this.createdAt, this.userId = 1, required this.user});

  factory MoodTracker.fromJson(Map<String, dynamic> json) => _$MoodTrackerFromJson(json);
  Map<String, dynamic> toJson() => _$MoodTrackerToJson(this);
}