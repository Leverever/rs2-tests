import 'package:ecommerce_mobile/model/user_challenge.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';

class UserChallengeProvider extends BaseProvider<UserChallenge>{
  UserChallengeProvider() : super("UserChallenge");

  @override
  UserChallenge fromJson(data) {
    // TODO: implement fromJson
    return UserChallenge.fromJson(data);
  }
}