// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transaction _$TransactionFromJson(Map<String, dynamic> json) => Transaction(
      (json['id'] as num).toInt(),
      (json['userId'] as num).toInt(),
      (json['categoryId'] as num).toInt(),
      json['category'] == null
          ? null
          : TransactionCategory.fromJson(
              json['category'] as Map<String, dynamic>),
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      (json['amount'] as num).toDouble(),
      $enumDecode(_$TransactionStatusEnumMap, json['status']),
      DateTime.parse(json['createdAt'] as String),
      json['description'] as String,
    );

Map<String, dynamic> _$TransactionToJson(Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'categoryId': instance.categoryId,
      'category': instance.category,
      'user': instance.user,
      'amount': instance.amount,
      'status': _$TransactionStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'description': instance.description,
    };

const _$TransactionStatusEnumMap = {
  TransactionStatus.Planned: 0,
  TransactionStatus.Finished: 1,
  TransactionStatus.Cancelled: 2,
};
