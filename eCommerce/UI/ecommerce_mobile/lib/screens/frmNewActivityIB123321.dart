import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/activity.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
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

class NewActivity extends StatefulWidget {
  UserActivity? activity;
  NewActivity({super.key, this.activity});

  @override
  State<NewActivity> createState() => _NewActivityState();
}

class _NewActivityState extends State<NewActivity> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late ActivityProvider activityProvider;
  late UserProvider userProvider;
  late UserActivityProvider userActivityProvider;

  SearchResult<User>? users;
  SearchResult<Activity>? activities;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    activityProvider = Provider.of<ActivityProvider>(context, listen: false);
    userProvider =
        Provider.of<UserProvider>(context, listen: false);
    userActivityProvider =
        Provider.of<UserActivityProvider>(context, listen: false);

    _initalValue = {
      "note": widget.activity?.note,
      "userId": widget.activity?.userId,
      "activityId": widget.activity?.activityId,
    };
    print("widget.product");
    print(_initalValue);

    initFormData();
  }

  initFormData() async {
    users = await userProvider.get();
    activities = await activityProvider.get(filter: {"retrieveAll":true});

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "New/Edit activity",
      child: Column(children: [
        _buildForm(),
        _buildSaveButton()
      ],),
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
            widget.activity = await userActivityProvider.insert(request);
          } else {
            widget.activity = await userActivityProvider.update(widget.activity!.id, request);
          }
        }

        if(mounted && Navigator.canPop(context))
        {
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
                name: "note",
                decoration: InputDecoration(labelText: "Note"),
                maxLines: 3,
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "userId",
                    decoration: InputDecoration(labelText: "Unit of Measure"),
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
                    items: activities?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.name)))
                            .toList() ??
                        [],
                  ))
                ],
              ),
              
            ],
          ),
        ));
  }
}
