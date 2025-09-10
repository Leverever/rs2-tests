import 'package:json_annotation/json_annotation.dart';

part 'transaction_category.g.dart';

@JsonSerializable()
class TransactionCategory {
  final int id;
  final String name;
  final String type;

  TransactionCategory(this.id, this.name, this.type);

  factory TransactionCategory.fromJson(Map<String, dynamic> json) => _$TransactionCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionCategoryToJson(this);
} 