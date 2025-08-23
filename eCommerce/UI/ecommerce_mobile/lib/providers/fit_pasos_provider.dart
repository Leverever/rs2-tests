import 'package:ecommerce_mobile/model/fit_pasos.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';

class FitPasosProvider extends BaseProvider<FitPasos>{
  FitPasosProvider() : super("FITPasos");

  @override
  FitPasos fromJson(data) {
    // TODO: implement fromJson
    return FitPasos.fromJson(data);
  }
}