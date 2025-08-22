import 'dart:convert';

import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class UserProvider extends BaseProvider<User>{
  UserProvider() : super("Users");

  Future<List<User>> getUsers(dynamic filter) async{
    var url = "${BaseProvider.baseUrl}$endpoint";

    if (filter != null) {
      var queryString = getQueryString(filter);
      url = "$url?$queryString";
    }

    var uri = Uri.parse(url);
    var headers = createHeaders();
    print(uri);

    var response = await http.get(uri, headers: headers);

    if (isValidResponse(response)) {
      var data = jsonDecode(response.body);

      return List<User>.from(data.map((e) => fromJson(e)));
    } else {
      throw new Exception("Unknown error");
    }
  }

  @override
  User fromJson(data) {
    // TODO: implement fromJson
    return User.fromJson(data);
  }
}