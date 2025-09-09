import 'dart:convert';

import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class UserActivityProvider extends BaseProvider<UserActivity>{
  UserActivityProvider() : super("UserActivity");
  
  @override
  UserActivity fromJson(data) {
    // TODO: implement fromJson
    return UserActivity.fromJson(data);
  }

  Future<UserActivity> changeStatus(int id) async {
    var url = "${BaseProvider.baseUrl}UserActivity/status/$id";
    print(url);

    var uri = Uri.parse(url);
    var headers = createHeaders();

    var response = await http.put(uri, headers: headers);

    if (isValidResponse(response)) {
      var data = jsonDecode(response.body);

      return fromJson(data);
    } else {
      throw new Exception("Unknown error");
    }
  }
}