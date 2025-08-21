import 'dart:convert';

import 'package:ecommerce_mobile/model/mood_tracker.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class MoodTrackerProvider extends BaseProvider<MoodTracker>{
  MoodTrackerProvider() : super("MoodTracker");

  @override
  MoodTracker fromJson(data) {
    // TODO: implement fromJson
    return MoodTracker.fromJson(data);
  }

  Future<List<String>> getMoods() async {
    Uri url = Uri.parse("${BaseProvider.baseUrl!}$endpoint/moods");
    var res = await http.get(url, headers: createHeaders());
    if (isValidResponse(res)) {
      var data = jsonDecode(res.body);
      return List<String>.from(data);
    } else {
      throw Exception("Unknown error");
    }
  }
}