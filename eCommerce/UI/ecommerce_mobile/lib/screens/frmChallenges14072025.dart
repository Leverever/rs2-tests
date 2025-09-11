import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/challenge.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user_challenge.dart';
import 'package:ecommerce_mobile/providers/user_challenge_provider.dart';
import 'package:ecommerce_mobile/screens/frmPeerChallenge14072025New.dart';
import 'package:ecommerce_mobile/screens/peer_challenges_list.dart';
import 'package:ecommerce_mobile/screens/user_challenge_edit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class ChallengeList extends StatefulWidget {
  const ChallengeList({super.key});

  @override
  State<ChallengeList> createState() => _ChallengeListState();
}

class _ChallengeListState extends State<ChallengeList> {
  late UserChallengeProvider challengeProvider;

  SearchResult<UserChallenge>? challenges;
  var key = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _filter = {"retrieveAll": true};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    challengeProvider = context.read<UserChallengeProvider>();
    _loadData();
  }

  _loadData() async {
    challenges = await challengeProvider.get(filter: _filter);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if(challenges == null) return CircularProgressIndicator();

    Map<String, int> sums = {};

     ChallengeType.values.forEach((a) {
      sums.addAll({a.name: challenges!.items!.where((b) => b.status == ChallengeStatus.Finished && b.challenge!.type == a).length});
     });

    return MasterScreen(
      title: "Challenges List",
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                FilledButton(
                    onPressed: () async {
                      var res = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PeerChallengeList(
                                  userId: _filter["userId"])));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: Text("Pregledaj Peer Izazove")),
                FilledButton(
                    onPressed: () async {
                      var res = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PeerChallengeNew()));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: Text("Dodaj")),
              ],
            ),
            _buildSearch(),
            _buildResultView(),
            Text(ChallengeType.values.map((a) => "${a.name}: ${sums[a.name]}").join(", "))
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
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: FormBuilderDropdown(
                  name: "1",
                  items: [
                    DropdownMenuItem(value: null, child: Text("All")),
                    ...ChallengeStatus.values.map((e) =>
                        DropdownMenuItem(value: e.index, child: Text(e.name)))
                  ],
                  onChanged: (value) {
                    _filter.addAll({"challengeStatus": value});
                    _loadData();
                  },
                ),
              ),
              Expanded(
                child: FormBuilderDropdown(
                  name: "2",
                  items: [
                    DropdownMenuItem(value: null, child: Text("All")),
                    ...ChallengeType.values.map((e) =>
                        DropdownMenuItem(value: e.index, child: Text(e.name)))
                  ],
                  onChanged: (value) {
                    _filter.addAll({"challengeType": value});
                    _loadData();
                  },
                ),
              ),
              Expanded(
                child: FormBuilderDateTimePicker(
                  name: "3",
                  inputType: InputType.date,
                  onChanged: (value) {
                    _filter.addAll({"createdAt": value});
                    key.currentState?.save();
                    _loadData();
                  },
                  decoration: InputDecoration(
                    labelText: "Created date",
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  _filter.addAll({"createdAt": null});
                  _filter = {"retrieveAll": true};
                  key.currentState?.reset();
                  _loadData();
                },
                icon: Icon(Icons.clear),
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
            DataColumn(label: Text("Name")),
            DataColumn(label: Text("Type")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Progress")),
            DataColumn(label: Text("Acceptance Date")),
            DataColumn(label: Text("Reward Title & Type"))
          ],
          rows: challenges?.items
                  ?.map((e) => DataRow(
                          onSelectChanged: (value) async {
                            var res = await Navigator.push<bool>(context, MaterialPageRoute(builder: (context) => UserChallengeEdit(userChallenge: e)));

                            if(res != null && res)
                            {
                              _loadData();
                            }
                          },
                          cells: [
                            DataCell(Text(e.challenge?.name ?? "")),
                            DataCell(Text(e.challenge?.type.name ?? "")),
                            DataCell(Text(e.status.name)),
                            DataCell(Text(e.progress.toString())),
                            DataCell(Text(e.acceptedDate.toString())),
                            DataCell(Text("${e.rewardTitle ?? ""} - ${e.rewardType ?? ""}")),
                          ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }
}
