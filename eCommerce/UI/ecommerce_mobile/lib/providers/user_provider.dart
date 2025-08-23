import 'dart:convert';

import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class UserProvider extends BaseProvider<User>{
  UserProvider() : super("Users");

  Future<List<User>> getUsers() async {
    var url = "${BaseProvider.baseUrl}$endpoint";

    var uri = Uri.parse(url);
    var headers = createHeaders();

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