import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/product.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/user_activity_provider.dart';
import 'package:ecommerce_mobile/screens/frmNewActivityIB123321.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class ActivitesList extends StatefulWidget {
  const ActivitesList({super.key});

  @override
  State<ActivitesList> createState() => _ActivitesListState();
}

class _ActivitesListState extends State<ActivitesList> {
  UserActivityProvider? activityProvider;
  var key = GlobalKey<FormBuilderState>();

  SearchResult<UserActivity>? activities;

  Map<String, dynamic> _filter = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    activityProvider ??= context.read<UserActivityProvider>();
    _loadData();
  }

  _loadData() async {
    activities = await activityProvider?.get(filter: _filter);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (activities == null) {
      return const SizedBox.expand(child: const CircularProgressIndicator());
    }
    int points = activities?.items?.where((e) => e.status == ActivityStatus.Completed && e.numberOfPoints > 0).map((e) => e.numberOfPoints).fold(0, (sum, e) => sum == null ? 0 : sum + e) ?? 0;

    return MasterScreen(
      title: "Activities List",
      child: Center(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilledButton(
                    onPressed: () async {
                      var res = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ActivityDetail()));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: Text("New User Activity"))
              ],
            ),
            _buildSearch(),
            _buildResultView(),
            Text("Broj bodova prikazanih aktivnosti: $points")
          ],
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
        padding: EdgeInsets.all(10),
        child: FormBuilder(
          key: key,
          child: Row(
            children: [
              Expanded(
                child: FormBuilderDropdown(
                  name: "status",
                  initialValue: null,
                  decoration: InputDecoration(labelText: "Status"),
                  items: [
                    const DropdownMenuItem(value: null, child: Text("All")),
                    ...ActivityStatus.values.map((e) =>
                        DropdownMenuItem(value: e.index, child: Text(e.name)))
                  ],
                  onChanged: (value) {
                    _filter.addAll({"activityStatus": value});
                    _loadData();
                  },
                ),
              )
            ],
          ),
        ));
  }

  Widget _buildResultView() {
    return Expanded(
        child: Container(
      width: double.infinity,
      child: SingleChildScrollView(
        child: DataTable(
          columns: [
            DataColumn(label: Text("Full Name")),
            DataColumn(label: Text("Name")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Due Date")),
          ],
          rows: activities?.items
                  ?.map((e) => DataRow(
                          onSelectChanged: (value) async {
                            var res = await Navigator.push<bool>(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        ActivityDetail(activity: e)));

                            if (res != null && res) {
                              _loadData();
                            }
                          },
                          cells: [
                            DataCell(Text(e.user!.fullName)),
                            DataCell(Text(e.activity!.name)),
                            DataCell(Text(e.status.name)),
                            DataCell(
                                Text(e.activity!.dueDate.toIso8601String())),
                          ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }
}
