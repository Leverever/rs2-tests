import 'package:ecommerce_mobile/model/peer_challenge.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';
import 'package:http/http.dart' as http;

class PeerChallengeProvider extends BaseProvider<PeerChallenge> {
  PeerChallengeProvider() : super("PeerChallenge");

  @override
  PeerChallenge fromJson(data) {
    // TODO: implement fromJson
    return PeerChallenge.fromJson(data);
  }

  Future acceptChallenge(int id) async {
    var url = "${BaseProvider.baseUrl}$endpoint/accept/$id";
    var uri = Uri.parse(url);
    var headers = createHeaders();

    var response = await http.put(uri, headers: headers);

    if (isValidResponse(response)) {
      return;
    } else {
      throw new Exception("Unknown error");
    }
  }
}
