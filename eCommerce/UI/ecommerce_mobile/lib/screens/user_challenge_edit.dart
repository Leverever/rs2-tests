import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/challenge.dart';
import 'package:ecommerce_mobile/model/peer_challenge.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/model/user_challenge.dart';
import 'package:ecommerce_mobile/providers/challenge_provider.dart';
import 'package:ecommerce_mobile/providers/peer_challenge_provider.dart';
import 'package:ecommerce_mobile/providers/user_challenge_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:file_picker/file_picker.dart';

class UserChallengeEdit extends StatefulWidget {
  UserChallenge userChallenge;
  UserChallengeEdit({super.key, required this.userChallenge});

  @override
  State<UserChallengeEdit> createState() => _UserChallengeEditState();
}

class _UserChallengeEditState extends State<UserChallengeEdit> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late UserProvider userProvider;
  late ChallengeProvider challengeProvider;
  late UserChallengeProvider userChallengeProvider;

  SearchResult<User>? users;
  SearchResult<Challenge>? challenges;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<UserProvider>(context, listen: false);
    challengeProvider = Provider.of<ChallengeProvider>(context, listen: false);
    userChallengeProvider =
        Provider.of<UserChallengeProvider>(context, listen: false);
    print("widget.product");
    print(_initalValue);

    _initalValue = {
      "progress": widget.userChallenge.progress.toString(),
      "challengeStatus": widget.userChallenge.status.index,
    };

    initFormData();
  }

  initFormData() async {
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
          request["progress"] = int.parse(request["progress"]);
          if (widget.userChallenge == null) {
            widget.userChallenge = await userChallengeProvider.insert(request);
          } else {
            widget.userChallenge = await userChallengeProvider.update(
                widget.userChallenge!.id, request);
          }

          if (mounted && Navigator.canPop(context))
            Navigator.pop(context, true);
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
                name: "progress",
                decoration: InputDecoration(labelText: "Progress"),
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                          name: "challengeStatus",
                          decoration: InputDecoration(labelText: "Status"),
                          items: ChallengeStatus.values
                              .map((e) => DropdownMenuItem(
                                  value: e.index, child: Text(e.name)))
                              .toList())),
                ],
              ),
            ],
          ),
        ));
  }
}
