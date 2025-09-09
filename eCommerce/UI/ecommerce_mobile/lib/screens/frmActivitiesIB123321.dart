import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/product.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/activity_provider.dart';
import 'package:ecommerce_mobile/providers/user_activity_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:ecommerce_mobile/screens/frmNewActivityIB123321.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class ActivityList extends StatefulWidget {
  const ActivityList({super.key});

  @override
  State<ActivityList> createState() => _ActivityListState();
}

class _ActivityListState extends State<ActivityList> {
  late UserActivityProvider activityProvider;

  SearchResult<UserActivity>? activites;
  Map<String, dynamic> _filter = {"retrieveAll": true};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    activityProvider = context.read<UserActivityProvider>();

    _loadData();
  }

  _loadData() async {
    activites = await activityProvider.get(filter: _filter);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if(activites == null)
    {
      return CircularProgressIndicator();
    }

    int points = activites!.items!.fold(0, (a, b) => a + b.numberOfPoints);

    return MasterScreen(
      title: "Activity List",
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilledButton(
                    onPressed: () async {
                      var res = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => NewActivity()));
                
                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: Text("New activity")),
              ],
            ),
            _buildSearch(),
            _buildResultView(),
            Text("Number of points: $points")
          ],
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
        padding: EdgeInsets.all(10),
        child: FormBuilder(
          child: Row(
            children: [
              Expanded(
                  child: FormBuilderDropdown(
                name: "name",
                initialValue: null,
                items: [
                  const DropdownMenuItem(value: null, child: Text("All")),
                  ...ActivityStatus.values
                      .map((e) => DropdownMenuItem(
                            value: e.index,
                            child: Text(e.name),
                          ))
                      .toList()
                ],
                onChanged: (value) {
                  _filter.addAll({"activityStatus": value});
                  _loadData();
                },
              ))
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
            DataColumn(label: Text("Change Status")),
          ],
          rows: activites?.items
                  ?.map((e) => DataRow(
                          onSelectChanged: (value) async {
                            var res = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        NewActivity(activity: e)));

                            if (res != null && res) {
                              _loadData();
                            }
                          },
                          cells: [
                            DataCell(Text(e.user!.fullName)),
                            DataCell(Text(e.activity!.name)),
                            DataCell(Text(e.status.name)),
                            DataCell(Text(e.dateAssigned.toIso8601String())),
                            DataCell(FilledButton(
                              child: Text("Change"),
                              onPressed: () async {
                                await activityProvider.changeStatus(e.id);

                                _loadData();
                              },
                            )),
                          ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }
}
