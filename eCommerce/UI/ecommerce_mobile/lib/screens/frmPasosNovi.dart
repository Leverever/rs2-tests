import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/fit_pasos.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/fit_pasos_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:provider/provider.dart';

class PasosNewEdit extends StatefulWidget {
  PasosNewEdit({super.key, this.pasos});
  FitPasos? pasos;

  @override
  State<PasosNewEdit> createState() => _PasosNewEditState();
}

class _PasosNewEditState extends State<PasosNewEdit> {
  final _formKey = GlobalKey<FormBuilderState>();

  FitPasosProvider? _provider;
  UserProvider? _userProvider;
  List<User>? _users;
  bool _isLoading = true;
  Map<String, dynamic>? _initalValue;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    if (_provider == null) {
      _provider = Provider.of<FitPasosProvider>(context, listen: false);
      _userProvider = Provider.of<UserProvider>(context, listen: false);

      if (widget.pasos != null) {
        _initalValue = {
          "userId": widget.pasos?.userId,
          "isActive": widget.pasos?.isActive,
          "validUntil": widget.pasos?.validUntil
        };
      }

      _loadData();
    }
  }

  _loadData() async {
    _users ??= await _userProvider?.getUsers();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return MasterScreen(title: "Pasos", child: _buildForm(context));
  }

  Padding _buildForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: FormBuilder(
          key: _formKey,
          initialValue: _initalValue ?? {},
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: Column(
            children: [
              FormBuilderDropdown<int>(
                name: 'userId',
                decoration: InputDecoration(
                  labelText: "Korisnik",
                ),
                items: _users
                        ?.map((u) => DropdownMenuItem<int>(
                              value: u.id,
                              child: Text(u.fullName),
                            ))
                        .toList() ??
                    [],
                validator: (value) => value == null ? "Required" : null,
              ),
              FormBuilderDateTimePicker(
                name: "validUntil",
                inputType: InputType.date,
                decoration: InputDecoration(
                  labelText: "Validno do",
                ),
                validator: (value) => value == null ? "Required" : null,
              ),
              FormBuilderCheckbox(
                  name: "isActive",
                  initialValue:
                      widget.pasos == null ? true : widget.pasos!.isActive,
                  title: Text("Aktivan")),
              FilledButton(
                  onPressed: () async {
                    if (_formKey.currentState?.saveAndValidate() ?? false) {
                      var value = Map<String, dynamic>.from(
                          _formKey.currentState!.value);
                      value["validUntil"] =
                          (value["validUntil"] as DateTime).toIso8601String();

                      if (widget.pasos == null) {
                        await _provider?.insert(value);
                      } else {
                        await _provider?.update(widget.pasos!.id, value);
                      }

                      if (context.mounted) {
                        Navigator.pop(context, true);
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Spremljeno")));
                      }
                    }
                  },
                  child: Text("Save"))
            ],
          )),
    );
  }
}
