import 'package:json_annotation/json_annotation.dart';

enum TodoStatus {
  @JsonValue(0)
  U_Toku,
   @JsonValue(1)
  Realizirana,
   @JsonValue(2)
  Istekla,
}