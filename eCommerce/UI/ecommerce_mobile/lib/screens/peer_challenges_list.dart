import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/peer_challenge.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/model/user_challenge.dart';
import 'package:ecommerce_mobile/providers/peer_challenge_provider.dart';
import 'package:ecommerce_mobile/providers/user_challenge_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:ecommerce_mobile/screens/frmPeerChallenge14072025New.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class PeerChallengeList extends StatefulWidget {
  const PeerChallengeList({super.key, this.userId});
  final int? userId;

  @override
  State<PeerChallengeList> createState() => _PeerChallengeListState();
}

class _PeerChallengeListState extends State<PeerChallengeList> {
  late PeerChallengeProvider challengeProvider;

  SearchResult<PeerChallenge>? challenges;
  SearchResult<User>? users;

  Map<String, dynamic> _filter = {"retrieveAll": true};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    challengeProvider = context.read<PeerChallengeProvider>();
    _filter.addAll(
        {"challengedId": widget.userId, "status": PeerStatus.Sent.index});
    _loadData();
  }

  _loadData() async {
    challenges = await challengeProvider.get(filter: _filter);
    users ??= await context.read<UserProvider>().get();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Peer Challenges List",
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FilledButton(
                onPressed: () async {
                  Navigator.pop(context);
                },
                child: Text("Nazad")),
            _buildSearch(),
            _buildResultView()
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
                name: "challengedId",
                initialValue: null,
                decoration: InputDecoration(labelText: "Challenged"),
                items: [
                  DropdownMenuItem(value: null, child: Text("All")),
                  ...users?.items
                          ?.map((e) => DropdownMenuItem(
                              value: e.id, child: Text(e.fullName)))
                          .toList() ??
                      []
                ],
                onChanged: (value) {
                  _filter.addAll({"challengedId": value});
                  _loadData();
                },
              )),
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
            DataColumn(label: Text("Message")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Sent by")),
            DataColumn(label: Text("Challenged")),
            DataColumn(label: Text("Accept"))
          ],
          rows: challenges?.items
                  ?.map((e) => DataRow(
                          onSelectChanged: (value) {
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailsScreen(product: e)));
                          },
                          cells: [
                            DataCell(Text(e.challenge?.name ?? "")),
                            DataCell(Text(e.challenge?.type.name ?? "")),
                            DataCell(Text(e.message)),
                            DataCell(Text(e.status.name)),
                            DataCell(Text(e.challenger?.fullName ?? "")),
                            DataCell(Text(e.challenged?.fullName ?? "")),
                            DataCell(FilledButton(
                              onPressed: () async {
                                await challengeProvider.acceptChallenge(e.id);

                                if (mounted && Navigator.canPop(context))
                                  Navigator.pop(context, true);
                              },
                              child: Text("Accept Challenge"),
                            ))
                          ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }
}
