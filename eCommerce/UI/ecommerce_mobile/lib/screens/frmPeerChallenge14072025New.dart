import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/challenge.dart';
import 'package:ecommerce_mobile/model/peer_challenge.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/challenge_provider.dart';
import 'package:ecommerce_mobile/providers/peer_challenge_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:file_picker/file_picker.dart';

class PeerChallengeNew extends StatefulWidget {
  PeerChallenge? peerChallenge;
  PeerChallengeNew({super.key, this.peerChallenge});

  @override
  State<PeerChallengeNew> createState() => _PeerChallengeNewState();
}

class _PeerChallengeNewState extends State<PeerChallengeNew> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late UserProvider userProvider;
  late ChallengeProvider challengeProvider;
  late PeerChallengeProvider peerProvider;

  SearchResult<User>? users;
  SearchResult<Challenge>? challenges;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<UserProvider>(context, listen: false);
    challengeProvider = Provider.of<ChallengeProvider>(context, listen: false);
    peerProvider = Provider.of<PeerChallengeProvider>(context, listen: false);
    print("widget.product");
    print(_initalValue);

    initFormData();
  }

  initFormData() async {
    users = await userProvider.get();
    challenges = await challengeProvider.get(filter: {"retrieveAll": true});

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "New Peer Challenge",
      child: Column(
        children: [_buildForm(), _buildSaveButton()],
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: () async {
        formKey.currentState?.saveAndValidate();
        if (formKey.currentState?.validate() ?? false) {
          print(formKey.currentState?.value.toString());
          var request = Map.from(formKey.currentState?.value ?? {});
          if (widget.peerChallenge == null) {
            widget.peerChallenge = await peerProvider.insert(request);
          } else {
            widget.peerChallenge =
                await peerProvider.update(widget.peerChallenge!.id, request);
          }

          if(mounted && Navigator.canPop(context)) Navigator.pop(context, true);
        }
      },
      child: Text("Save"),
    );
  }

  Widget _buildForm() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return FormBuilder(
        key: formKey,
        initialValue: _initalValue,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              FormBuilderTextField(
                name: "message",
                decoration: InputDecoration(labelText: "Message"),
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "challengerId",
                    decoration: InputDecoration(labelText: "Challenger"),
                    items: users?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.fullName)))
                            .toList() ??
                        [],
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "challengedId",
                    decoration: InputDecoration(labelText: "Challenged"),
                    items: users?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.fullName)))
                            .toList() ??
                        [],
                  )),
                ],
              ),
              FormBuilderDropdown(
                name: "challengeId",
                decoration: InputDecoration(labelText: "Challenge"),
                items: challenges?.items
                        ?.map((e) =>
                            DropdownMenuItem(value: e.id, child: Text(e.name)))
                        .toList() ??
                    [],
              )
            ],
          ),
        ));
  }
}
