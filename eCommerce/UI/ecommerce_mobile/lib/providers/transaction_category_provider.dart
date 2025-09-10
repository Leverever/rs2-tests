import 'package:ecommerce_mobile/model/transaction_category.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';

class TransactionCategoryProvider extends BaseProvider<TransactionCategory>{
  TransactionCategoryProvider() : super("TransactionCategory");

  @override
  TransactionCategory fromJson(data) {
    // TODO: implement fromJson
    return TransactionCategory.fromJson(data);
  }
}