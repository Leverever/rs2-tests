import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/todo.dart';
import 'package:ecommerce_mobile/model/todo_status.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/todo_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:provider/provider.dart';

class ToDoNew extends StatefulWidget {
  ToDoNew({super.key, this.todo});
  ToDo? todo;

  @override
  State<ToDoNew> createState() => _ToDoNewState();
}

class _ToDoNewState extends State<ToDoNew> {
  final _formKey = GlobalKey<FormBuilderState>();
  bool isLoading = true;
  List<User>? users;
  late Map<String, dynamic> _initalValue;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initalValue = {
      "title": widget.todo?.title,
      "description": widget.todo?.description,
      "userId": widget.todo?.userId,
      "status": widget.todo?.status,
      "realizationDate": widget.todo?.realizationDate,
    };
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();

    _loadData();
  }

  _loadData() async {
    users =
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
      title: "Dodaj aktivnost",
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [_buildForm(), _buildSave()]),
      ),
    );
  }

  _buildForm() {
    return FormBuilder(
        key: _formKey,
        initialValue: _initalValue,
        autovalidateMode: AutovalidateMode.onUnfocus,
        child: Column(
          children: [
            FormBuilderTextField(
              name: "title",
              decoration: const InputDecoration(labelText: "Naziv aktivnosti"),
              validator: (value) => value == null ? "Required" : null,
            ),
            FormBuilderTextField(
              name: "description",
              decoration: const InputDecoration(labelText: "Opis aktivnosti"),
              maxLines: 3,
            ),
            if (widget.todo != null)
              FormBuilderDropdown(
                name: "status",
                decoration: InputDecoration(labelText: "Status"),
                items: TodoStatus.values
                    .map((status) => DropdownMenuItem<TodoStatus>(
                          value: status,
                          child: Text(status.name),
                        ))
                    .toList(),
                validator: (value) => value == null ? "Required" : null,
              ),
            FormBuilderDateTimePicker(
              name: "realizationDate",
              decoration: InputDecoration(labelText: "Datum realizacije"),
              initialDate: widget.todo == null
                  ? DateTime.now()
                  : widget.todo!.realizationDate,
              validator: (value) => value == null ? "Required" : null,
            ),
            FormBuilderDropdown(
              name: "userId",
              decoration: InputDecoration(labelText: "Korisnik"),
              items: users
                      ?.map((u) => DropdownMenuItem<int>(
                            value: u.id,
                            child: Text("${u.firstName} ${u.lastName}"),
                          ))
                      .toList() ??
                  [],
              validator: (value) => value == null ? "Required" : null,
            ),
          ],
        ));
  }

  _buildSave() {
    return FilledButton(
        onPressed: () async {
          if (_formKey.currentState?.saveAndValidate() ?? false) {
            var p = Provider.of<TodoProvider>(context, listen: false);
            var request = Map.from(_formKey.currentState!.value);
            request["realizationDate"] = (request["realizationDate"] as DateTime).toIso8601String();
            if(widget.todo == null)
            {
              request["status"] = TodoStatus.U_Toku.index;
              widget.todo = await p.insert(request);
            }
            else
            {
              request["status"] = (request["status"] as TodoStatus).index;
              widget.todo = await p.update(widget.todo!.id,request);
            }
            if (mounted && Navigator.canPop(context)) {
              Navigator.pop(context, true);
            }
          }
        },
        child: const Text("Spremi"));
  }
}
