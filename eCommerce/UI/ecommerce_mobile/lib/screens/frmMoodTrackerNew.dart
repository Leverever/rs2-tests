import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/mood_tracker.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/mood_tracker_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class Frmmoodtrackernew extends StatefulWidget {
  Frmmoodtrackernew({super.key, this.mood});
  MoodTracker? mood;

  @override
  State<Frmmoodtrackernew> createState() => _FrmmoodtrackernewState();
}

class _FrmmoodtrackernewState extends State<Frmmoodtrackernew> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late MoodTrackerProvider moodTrackerProvider;
  late List<User> users;
  late List<String> moods;

  bool isLoading = true;

  initFormData() async {
    //users = await Provider.of<UserProvider>(context, listen: false).get();
    moods = await moodTrackerProvider.getMoods();
    if (mounted) {
      users =
          await Provider.of<UserProvider>(context, listen: false).getUsers();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    moodTrackerProvider =
        Provider.of<MoodTrackerProvider>(context, listen: false);

    _initalValue = {
      "value": widget.mood?.value,
      "description": widget.mood?.description,
      "userId": widget.mood?.userId,
      "createdAt": widget.mood?.createdAt,
    };
    print("widget.product");
    print(_initalValue);

    initFormData();
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: () async {
        formKey.currentState?.saveAndValidate();
        if (formKey.currentState?.validate() ?? false) {
          print(formKey.currentState?.value.toString());
          var request = Map.from(formKey.currentState?.value ?? {});
          request["createdAt"] =
              (request["createdAt"] as DateTime).toIso8601String();
          if (widget.mood == null) {
            widget.mood = await moodTrackerProvider.insert(request);
          } else {
            widget.mood =
                await moodTrackerProvider.update(widget.mood!.id, request);
          }
          if (mounted && Navigator.canPop(context)) {
            Navigator.pop(context, true);
          }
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
            spacing: 20,
            children: [
              FormBuilderDropdown<String>(
                name: "value",
                validator: (value) => value == null ? "Required field" : null,
                decoration: InputDecoration(labelText: "Value"),
                items: moods
                    .map((e) =>
                        DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
              ),
              FormBuilderTextField(
                name: "description",
                maxLines: 3,
                decoration: InputDecoration(labelText: "Description"),
              ),
              if (widget.mood == null)
                FormBuilderDropdown(
                  name: "userId",
                  validator: (value) => value == null ? "Required field" : null,
                  decoration: InputDecoration(labelText: "User"),
                  items: users
                      .map((e) => DropdownMenuItem(
                          value: e.id,
                          child: Text("${e.firstName} ${e.lastName}")))
                      .toList(),
                ),
              FormBuilderDateTimePicker(
                name: "createdAt",
                decoration: InputDecoration(labelText: "CreatedAt"),
                inputType: InputType.date,
                validator: (value) => value == null ? "Required field" : null,
              ),
              // Row(
              //   children: [
              //     Expanded(
              //         child: FormBuilderField(
              //             name: "image",
              //             builder: (FormFieldState<dynamic> field) {
              //               return TextButton(
              //                 onPressed: () async {
              //                   FilePickerResult? result =
              //                       await FilePicker.platform.pickFiles();
              //                   if (result != null) {
              //                     _image = File(result.files.single.path!);
              //                     _base64Image = base64Encode(_image!.readAsBytesSync());
              //                   }
              //                 },
              //                 child: Text("Upload Image"),
              //               );
              //             }))
              //   ],
              // )
            ],
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Novi Mood",
      child: Column(
        children: [_buildForm(), _buildSaveButton()],
      ),
    );
  }
}
