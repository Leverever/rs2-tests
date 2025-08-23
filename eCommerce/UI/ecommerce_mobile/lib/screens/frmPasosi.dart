import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/fit_pasos.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/fit_pasos_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:ecommerce_mobile/screens/frmPasosNovi.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class PasosiList extends StatefulWidget {
  const PasosiList({super.key});

  @override
  State<PasosiList> createState() => _PasosiListState();
}

class _PasosiListState extends State<PasosiList> {
  FitPasosProvider? _provider;
  UserProvider? _userProvider;
  List<User>? _users;
  SearchResult<FitPasos>? _pasosi;
  Map<String, dynamic> _filter = {"retrieveAll": true};
  bool _isLoading = true;
  TextEditingController controller = TextEditingController();

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    if (_provider == null) {
      _provider = Provider.of<FitPasosProvider>(context, listen: false);
      _userProvider = Provider.of<UserProvider>(context, listen: false);

      _loadData();
    }
  }

  _loadData() async {
    _pasosi = await _provider?.get(filter: _filter);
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

    return MasterScreen(
      title: "FIT Pasoši",
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          spacing: 20,
          children: [_buildForm(), _buildNew(), _buildList()],
        ),
      ),
    );
  }

  _buildForm() {
    return FormBuilder(
        child: Column(
      children: [
        FormBuilderDropdown<int>(
          name: 'userId',
          decoration: InputDecoration(
            labelText: "Korisnik",
          ),
          initialValue: null,
          items: [
            DropdownMenuItem(value: null, child: Text("All")),
            ..._users!
                .map((u) => DropdownMenuItem<int>(
                      value: u.id,
                      child: Text(u.fullName),
                    ))
                .toList()
          ],
          onChanged: (value) {
            _filter.addAll({"userId": value});
            _loadData();
          },
        ),
        FormBuilderDateTimePicker(
          name: "validUntil",
          inputType: InputType.date,
          controller: controller,
          decoration: InputDecoration(
              labelText: "Validno do",
              suffixIcon: IconButton(
                  onPressed: () {
                    controller.clear();
                    _filter.addAll({"validUntil": null});
                    setState(() {});
                    _loadData();
                  },
                  icon: Icon(Icons.clear))),
          onChanged: (value) {
            _filter.addAll({"validUntil": value});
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
                  MaterialPageRoute(builder: (context) => PasosNewEdit()));

              if (res != null && res) {
                _loadData();
              }
            },
            child: Text("Dodaj pasos"))
      ],
    );
  }

  _buildList() {
    if (_pasosi?.items?.isEmpty ?? false) {
      return Text("Nisu pronadeni pasosi za ovaj upit");
    }

    return Expanded(
        child: ListView.builder(
            itemCount: _pasosi!.items!.length,
            itemBuilder: (context, i) => Card(
                  child: InkWell(
                    onTap: () async {
                      var res = await Navigator.of(context)
                          .push<bool>(MaterialPageRoute(
                              builder: (context) => PasosNewEdit(
                                    pasos: _pasosi!.items![i],
                                  )));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 10,
                        children: [
                          Text(_pasosi!.items![i].user!.fullName),
                          Text(
                              "Validno do: ${_pasosi!.items![i].validUntil.day}. ${_pasosi!.items![i].validUntil.month}. ${_pasosi!.items![i].validUntil.year}"),
                          Text(_pasosi!.items![i].isActive
                              ? "Aktivan"
                              : "Neaktivan"),
                        ],
                      ),
                    ),
                  ),
                )));
  }
}
