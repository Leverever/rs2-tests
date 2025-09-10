import 'package:ecommerce_mobile/model/transaction_category.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'transaction.g.dart';

enum TransactionStatus {
  @JsonValue(0)
  Planned,
  @JsonValue(1)
  Finished,
  @JsonValue(2)
  Cancelled
}

@JsonSerializable()
class Transaction {
  final int id;
  final int userId;
  final int categoryId;
  final TransactionCategory? category;
  final User? user;
  final double amount;
  final TransactionStatus status;
  final DateTime createdAt;
  final String description;

  Transaction(this.id, this.userId, this.categoryId, this.category, this.user, this.amount, this.status, this.createdAt, this.description);

  factory Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionToJson(this);
} 