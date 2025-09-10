import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/transaction.dart';
import 'package:ecommerce_mobile/model/transaction_category.dart';
import 'package:ecommerce_mobile/model/user.dart';
import 'package:ecommerce_mobile/providers/transaction_category_provider.dart';
import 'package:ecommerce_mobile/providers/transaction_provider.dart';
import 'package:ecommerce_mobile/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:file_picker/file_picker.dart';

class TransactionDetailScreen extends StatefulWidget {
  Transaction? transaction;
  TransactionDetailScreen({super.key, this.transaction});

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late UserProvider userProvider;
  late TransactionCategoryProvider transactionCategoryProvider;
  late TransactionProvider transactionProvider;
  double limitPercent = 0;

  SearchResult<TransactionCategory>? categories;
  SearchResult<User>? users;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<UserProvider>(context, listen: false);
    transactionCategoryProvider =
        Provider.of<TransactionCategoryProvider>(context, listen: false);
    transactionProvider =
        Provider.of<TransactionProvider>(context, listen: false);

    _initalValue = {
      "userId": widget.transaction?.userId,
      "categoryId": widget.transaction?.categoryId,
      "amount": widget.transaction?.amount.toString() ?? 0.toString(),
      "createdAt": widget.transaction?.createdAt,
      "description": widget.transaction?.description,
      "status": widget.transaction?.status.index
    };
    print("widget.product");
    print(_initalValue);
    initFormData();
  }

  initFormData() async {
    users = await userProvider.get();
    categories =
        await transactionCategoryProvider.get(filter: {"retrieveAll": true});

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Transaction Details",
      child: Column(
        children: [
          _buildForm(),
          _buildSaveButton(),
          if (limitPercent > 0.9 && limitPercent < 1)
            Text(
                "You've reached ${limitPercent * 100}% of your limit for the selected month"),
          if (limitPercent > 1)
            Text("You've reached 100% of your limit for the selected month")
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: limitPercent < 1
          ? () async {
              formKey.currentState?.saveAndValidate();
              if (formKey.currentState?.validate() ?? false) {
                print(formKey.currentState?.value.toString());
                var request = Map.from(formKey.currentState?.value ?? {});
                request["createdAt"] =
                    (request["createdAt"] as DateTime).toIso8601String();
                request["amount"] = double.parse(request["amount"]);
                if (widget.transaction == null) {
                  widget.transaction =
                      await transactionProvider.insert(request);
                } else {
                  widget.transaction = await transactionProvider.update(
                      widget.transaction!.id, request);
                }

                if (mounted && Navigator.canPop(context))
                  Navigator.pop(context, true);
              }
            }
          : null,
      child: Text("Save"),
    );
  }

  File? _image;
  String? _base64Image;

  _checkLimit() async {
    formKey.currentState?.saveAndValidate();
    if (formKey.currentState?.validate() ?? false) {
      print(formKey.currentState?.value.toString());
      var request = Map.from(formKey.currentState?.value ?? {});
      if (request["createdAt"] == null ||
          request["amount"] == null ||
          request["userId"] == null ||
          request["categoryId"] == null) return;
      request["createdAt"] =
          (request["createdAt"] as DateTime).toIso8601String();
      request["amount"] = double.parse(request["amount"]);
      limitPercent = await transactionProvider.checkLimit(request);
      setState(() {});
    }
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
                name: "amount",
                decoration: InputDecoration(labelText: "Amount"),
                readOnly: widget.transaction != null,
                onChanged: (value) {
                  _checkLimit();
                },
              ),
              FormBuilderTextField(
                name: "description",
                decoration: InputDecoration(labelText: "Description"),
                maxLines: 3,
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "userId",
                    decoration: InputDecoration(labelText: "Users"),
                    items: users?.items
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.fullName)))
                            .toList() ??
                        [],
                    onChanged: (value) {
                      _checkLimit();
                    },
                    enabled: widget.transaction == null,
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                          name: "categoryId",
                          decoration: InputDecoration(
                              labelText: "Transaction Category"),
                          items: categories?.items
                                  ?.map((e) => DropdownMenuItem(
                                      value: e.id, child: Text(e.name)))
                                  .toList() ??
                              [],
                          onChanged: (value) {
                            _checkLimit();
                          },
                          enabled: widget.transaction == null)),
                ],
              ),
              FormBuilderDateTimePicker(
                name: "createdAt",
                decoration: InputDecoration(labelText: "Transaction Date"),
                inputType: InputType.date,
                enabled: widget.transaction == null,
                initialDate: DateTime.now(),
                currentDate: DateTime.now(),
                firstDate: DateTime.now(),
                onChanged: (value) {
                  _checkLimit();
                },
              ),
              if (widget.transaction != null)
                FormBuilderDropdown(
                  name: "status",
                  decoration:
                      InputDecoration(labelText: "Transaction Category"),
                  items: TransactionStatus.values.map((e) => DropdownMenuItem(
                              value: e.index, child: Text(e.name)))
                          .toList(),
                )
            ],
          ),
        ));
  }
}
