// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionCategory _$TransactionCategoryFromJson(Map<String, dynamic> json) =>
    TransactionCategory(
      (json['id'] as num).toInt(),
      json['name'] as String,
      json['type'] as String,
    );

Map<String, dynamic> _$TransactionCategoryToJson(
        TransactionCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
    };
