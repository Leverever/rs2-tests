import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/todo.dart';
import 'package:ecommerce_mobile/model/todo_status.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/todo_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:ecommerce_mobile/screens/frmToDo4924Novi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:provider/provider.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  SearchResult<ToDo>? todos;
  TodoProvider? todoProvider;
  Map<String, dynamic> _filter = {"retrieveAll": true};
  bool isLoading = true;
  List<User>? users;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    if (todoProvider == null) {
      todoProvider = Provider.of<TodoProvider>(context, listen: false);
      _loadData();
    }
  }

  _loadData() async {
    todos = await todoProvider!.get(filter: _filter);
    print(_filter);
    users ??=
        await Provider.of<UserProvider>(context, listen: false).getUsers({});
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return MasterScreen(
        title: "Aktivnosti (Todo4924)",
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 20,
            children: [
              _buildForm(),
              _buildNew(),
              _buildList(),
            ],
          ),
        ));
  }

  _buildForm() {
    return FormBuilder(
        autovalidateMode: AutovalidateMode.onUnfocus,
        child: Column(
          children: [
            FormBuilderDropdown(
              name: "status",
              items: [DropdownMenuItem(value: null ,child: Text("All")), ...TodoStatus.values
                  .map((status) => DropdownMenuItem<TodoStatus>(
                        value: status,
                        child: Text(status.name),
                      ))
                  .toList()],
              decoration: InputDecoration(labelText: "Status"),
              onChanged: (value) {
                _filter["status"] = value?.index;
                _loadData();
              },
            ),
            FormBuilderDateTimePicker(
              name: "validUntil",
              resetIcon: Icon(Icons.clear),
              decoration: InputDecoration(labelText: "Datum realizacije"),
              onChanged: (value) {
                _filter["validUntil"] = (value as DateTime).toIso8601String();
                _loadData();
              },
            ),
            FormBuilderDropdown(
              name: "userId",
              items: users
                      ?.map((u) => DropdownMenuItem<int>(
                            value: u.id,
                            child: Text("${u.firstName} ${u.lastName}"),
                          ))
                      .toList() ??
                  [],
              decoration: InputDecoration(labelText: "Korisnik"),
              onChanged: (value) {
                _filter["userId"] = value;
                _loadData();
              },    
            ),
          ],
        ));
  }

  _buildNew() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FilledButton(
            onPressed: () async {
              var res = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(builder: (context) => ToDoNew()));

              if (res != null && res) {
                _loadData();
              }
            },
            child: const Text("Create new")),
      ],
    );
  }

  _buildList() {
    return Expanded(
        child: SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: SizedBox(
          height: 500,
          child: GridView(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 4 / 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 30),
            scrollDirection: Axis.vertical,
            children: _buildProductCardList(),
          ),
        ),
      ),
    ));
  }

  List<Widget> _buildProductCardList() {
    if (todos?.items?.isEmpty ?? false) {
      return [const Text("Nothing found...")];
    }

    List<Widget> list = todos!.items!
        .map((x) => Container(
              child: Column(
                children: [
                  Text(x.title),
                  Text(x.description),
                  Text("${x.user!.firstName} ${x.user!.lastName}"),
                  Text(x.status.name.replaceAll("_", " ")),
                  IconButton(
                      onPressed: () async {
                        var res = await Navigator.of(context)
                            .push<bool>(MaterialPageRoute(
                                builder: (context) => ToDoNew(
                                      todo: x,
                                    )));

                        if (res != null && res) {
                          _loadData();
                        }
                      },
                      icon: const Icon(Icons.edit))
                ],
              ),
            ))
        .cast<Widget>()
        .toList();

    return list;
  }
}
