import 'package:ecommerce_mobile/model/todo.dart';
import 'package:ecommerce_mobile/providers/base_provider.dart';

class TodoProvider extends BaseProvider<ToDo>{
  TodoProvider() : super("ToDo");

  @override
  ToDo fromJson(data) {
    // TODO: implement fromJson
    return ToDo.fromJson(data);
  }
}