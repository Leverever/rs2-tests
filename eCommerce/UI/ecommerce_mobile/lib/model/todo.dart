
import 'package:ecommerce_mobile/model/todo_status.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'todo.g.dart';

@JsonSerializable()
class ToDo {
  int id;
  String title;
  String description;
  DateTime realizationDate;
  int userId;
  User? user;
  TodoStatus status;

  ToDo({required this.id, this.title="", this.description="", required this.realizationDate, required this.userId, this.user, this.status=TodoStatus.U_Toku});

  factory ToDo.fromJson(Map<String, dynamic> json) => _$ToDoFromJson(json);
  Map<String, dynamic> toJson() => _$ToDoToJson(this);
}