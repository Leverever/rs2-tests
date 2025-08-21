import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/mood_tracker.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/mood_tracker_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:ecommerce_mobile/screens/frmMoodTrackerNew.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class Frmmoodtracker extends StatefulWidget {
  const Frmmoodtracker({super.key});

  @override
  State<Frmmoodtracker> createState() => _FrmmoodtrackerState();
}

class _FrmmoodtrackerState extends State<Frmmoodtracker> {
  MoodTrackerProvider? _moodTracker;
  Map<String, dynamic> _filter = {
    "retreiveAll": true,
    "includeTotalCount": true
  };
  SearchResult<MoodTracker>? _moods;
  List<String>? moodValues;
  bool _isLoading = true;
  List<User>? users;

  var formKey = GlobalKey<FormBuilderState>();

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    if (_moodTracker == null) {
      _moodTracker ??= Provider.of<MoodTrackerProvider>(context, listen: false);
      _loadData();
    }
  }

  _loadData() async {
    _moods = await _moodTracker!.get(filter: _filter);
    moodValues = await _moodTracker!.getMoods();
    if (mounted) {
      users =
          await Provider.of<UserProvider>(context, listen: false).getUsers();
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SizedBox.expand(
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    int happyC = _moods!.items!.where((c) => c.value == "Sretan").length;
    int sadC = _moods!.items!.where((c) => c.value == "Tužan").length;
    int excitedC = _moods!.items!.where((c) => c.value == "Uzbuđen").length;
    int tiredC = _moods!.items!.where((c) => c.value == "Umoran").length;
    int stressedC = _moods!.items!.where((c) => c.value == "Pod stresom").length;

    return MasterScreen(
      title: "MoodTracker",
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            SizedBox(
              height: 225,
              child: FormBuilder(
                  key: formKey,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                              onPressed: () {
                                if (formKey.currentState?.saveAndValidate() ??
                                    false) {
                                  _filter.addAll(formKey.currentState!.value);
                                  _loadData();
                                }
                              },
                              child: Text("Search"))
                        ],
                      ),
                      Expanded(
                        child: FormBuilderDropdown(
                          name: "userId",
                          initialValue: null,
                          decoration: InputDecoration(labelText: "User"),
                          items: users != null ? [ DropdownMenuItem(child: Text("All"), value: null,), ...users!.map((e) => DropdownMenuItem(
                                      value: e.id,
                                      child:
                                          Text("${e.firstName} ${e.lastName}")))
                                  .toList() ] : [DropdownMenuItem(child: Text("All"), value: null,)],
                        ),
                      ),
                      Expanded(
                          child: FormBuilderDropdown<String>(
                        name: "value",
                        decoration: InputDecoration(labelText: "Value"),
                        items: moodValues
                                ?.map((e) => DropdownMenuItem<String>(
                                    value: e, child: Text(e)))
                                .toList() ??
                            [],
                      )),
                      Row(
                        children: [
                          Expanded(
                            child: FormBuilderDateTimePicker(
                              name: "startDate",
                              decoration: InputDecoration(labelText: "Between"),
                              inputType: InputType.date,
                            ),
                          ),
                          Expanded(
                            child: FormBuilderDateTimePicker(
                              name: "endDate",
                              decoration: InputDecoration(labelText: "And"),
                              inputType: InputType.date,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilledButton(
                    onPressed: () async {
                      var res = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Frmmoodtrackernew()));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    child: const Text("Dodaj novi mood"))
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.separated(
                itemCount: _moods!.items!.length,
                itemBuilder: (context, index) {
                  var date = _moods!.items![index].createdAt;
                  var user = _moods!.items![index].user;
                  return ListTile(
                    onTap: () async {
                      var res = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Frmmoodtrackernew(
                                  mood: _moods!.items![index])));

                      if (res != null && res) {
                        _loadData();
                      }
                    },
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text(_moods!.items![index].value),
                        Text(_moods!.items![index].description),
                        Text("${user.firstName} ${user.lastName}"),
                      ],
                    ),
                    subtitle: Text("${date.day}.${date.month}.${date.year}"),
                  );
                },
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  thickness: 1,
                ),
              ),
            ),
            Center(
              child: Text("Sretan - $happyC, Tužan - $sadC, Uzbuđen - $excitedC, Umoran - $tiredC, Pod stresom - $stressedC", style: Theme.of(context).textTheme.labelSmall,)
            )
          ],
        ),
      ),
    );
  }
}
