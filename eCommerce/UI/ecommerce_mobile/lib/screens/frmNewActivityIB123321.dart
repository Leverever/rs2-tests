import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/activity.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/unit_of_measure.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/model/user_activity.dart';
import 'package:ecommerce_mobile/providers/activity_provider.dart';
import 'package:ecommerce_mobile/providers/user_activity_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:file_picker/file_picker.dart';

class ActivityDetail extends StatefulWidget {
  UserActivity? activity;
  ActivityDetail({super.key, this.activity});

  @override
  State<ActivityDetail> createState() => _ActivityDetailState();
}

class _ActivityDetailState extends State<ActivityDetail> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late UserActivityProvider activityProvider;
  late UserProvider userProvider;
  late ActivityProvider acProvider;

  SearchResult<User>? users;
  SearchResult<Activity>? activites;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    activityProvider =
        Provider.of<UserActivityProvider>(context, listen: false);
    userProvider = Provider.of<UserProvider>(context, listen: false);
    acProvider = Provider.of<ActivityProvider>(context, listen: false);

    _initalValue = {
      "userId": widget.activity?.userId,
      "activityId": widget.activity?.activityId,
      "note": widget.activity?.note,
    };
    print("widget.activity");
    print(_initalValue);

    initFormData();
  }

  initFormData() async {
    users = await userProvider.get();
    activites = await acProvider.get();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Activity New/Edit",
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
          if (widget.activity == null) {
            widget.activity = await activityProvider.insert(request);
          } else {
            widget.activity =
                await activityProvider.update(widget.activity!.id, request);
          }

          if (mounted && Navigator.of(context).canPop()) {
            Navigator.of(context).pop(true);
          }
        }
      },
      child: Text("Save"),
    );
  }

  File? _image;
  String? _base64Image;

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
                name: "note",
                decoration: InputDecoration(labelText: "Note"),
                maxLines: 3,
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "userId",
                    decoration: InputDecoration(labelText: "User"),
                    items: users?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.fullName)))
                            .toList() ??
                        [],
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "activityId",
                    decoration: InputDecoration(labelText: "Activity"),
                    items: activites?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.name)))
                            .toList() ??
                        [],
                  ))
                ],
              ),
              if (widget.activity != null)
                FilledButton(
                    onPressed: () async {
                      var request = widget.activity!.toJson();
                      request.addAll({"changeStatus": true});
                      print(request);
                      widget.activity = await activityProvider.update(
                          widget.activity!.id, request);

                      if (mounted && Navigator.of(context).canPop()) {
                        Navigator.of(context).pop(true);
                      }
                    },
                    child: Text("Change status"))
            ],
          ),
        ));
  }
}
