import 'package:ecommerce_mobile/model/transaction.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class TransactionProvider extends BaseProvider<Transaction>{
  TransactionProvider() : super("Transaction");

  @override
  Transaction fromJson(data) {
    // TODO: implement fromJson
    return Transaction.fromJson(data);
  }

  Future<double> checkLimit(dynamic request) async {
    var url = "${BaseProvider.baseUrl}Transaction/limit";

    if (request != null) {
      var queryString = getQueryString(request);
      url = "$url?$queryString";
    }

    var uri = Uri.parse(url);
    var headers = createHeaders();

    var response = await http.get(uri, headers: headers);

    if (isValidResponse(response)) {
      return double.parse(response.body);
    } else {
      throw new Exception("Unknown error");
    }
  }
}