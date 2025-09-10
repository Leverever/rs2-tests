import 'package:ecommerce_mobile/layouts/master_screen.dart';
import 'package:ecommerce_mobile/model/search_result.dart';
import 'package:ecommerce_mobile/model/transaction.dart';
import 'package:ecommerce_mobile/model/transaction_category.dart';
import 'package:ecommerce_mobile/providers/transaction_category_provider.dart';
import 'package:ecommerce_mobile/providers/transaction_provider.dart';
import 'package:ecommerce_mobile/providers/utils.dart';
import 'package:ecommerce_mobile/screens/frmTransakcijaNew25062025.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class TransactionList extends StatefulWidget {
  const TransactionList({super.key});

  @override
  State<TransactionList> createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {
  late TransactionProvider transactionProvider;
  Map<String, dynamic> _filter = {"retrieveAll": true};
  var key = GlobalKey<FormBuilderState>();

  SearchResult<Transaction>? transactions;
  SearchResult<TransactionCategory>? categories;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    transactionProvider = context.read<TransactionProvider>();
    _loadData();
  }

  _loadData() async {
    transactions = await transactionProvider.get(filter: _filter);
    if (mounted)
      categories ??= await context
          .read<TransactionCategoryProvider>()
          .get(filter: {"retrieveAll": true});
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (transactions == null || categories == null) {
      return CircularProgressIndicator();
    }

    Map<String, double> amounts = {};
    categories!.items!.forEach((a) {
      amounts.addAll({a.name: transactions!.items!.where((e) => e.categoryId == a.id).fold(0.0, (a, b) => a + b.amount)});
    });

    return MasterScreen(
      title: "Transactions",
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FilledButton(
                onPressed: () async {
                  var res = await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TransactionDetailScreen()));

                  if (res != null && res) {
                    _loadData();
                  }
                },
                child: Text("Dodaj")),
            _buildSearch(),
            _buildResultView(),
            Text(categories!.items!.map((a) => "${a.name}: ${amounts[a.name]}").join(", "))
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
            children: [
              Expanded(
                  child: FormBuilderDropdown(
                name: "categoryId",
                decoration: InputDecoration(labelText: "Transaction Category"),
                items: [
                  const DropdownMenuItem(value: null, child: Text("All")),
                  ...categories?.items?.map((e) =>
                          DropdownMenuItem(value: e.id, child: Text(e.name))) ??
                      []
                ],
                onChanged: (value) {
                  _filter.addAll({"categoryId": value});
                  _loadData();
                },
              )),
              Expanded(
                  child: FormBuilderDateTimePicker(
                name: "createdFrom",
                decoration: InputDecoration(labelText: "Date From"),
                inputType: InputType.date,
                onChanged: (value) {
                  _filter.addAll({"createdFrom": value?.toIso8601String()});
                  _loadData();
                },
              )),
              Expanded(
                  child: FormBuilderDateTimePicker(
                name: "createdTo",
                onChanged: (value) {
                  _filter.addAll({"createdTo": value?.toIso8601String()});
                  _loadData();
                },
                decoration: InputDecoration(labelText: "Date To"),
                inputType: InputType.date,
                
              )),
              FilledButton(onPressed: () {
                key.currentState?.save();
                key.currentState?.reset();
                _loadData();
              }, child: Text("Clear"))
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
            DataColumn(label: Text("Naziv kategorije")),
            DataColumn(label: Text("Iznos")),
            DataColumn(label: Text("Tip")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Datum")),
          ],
          rows: transactions?.items
                  ?.map((e) => DataRow(
                          onSelectChanged: (value) async {
                            var res = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        TransactionDetailScreen(
                                            transaction: e)));

                            if (res != null && res) {
                              _loadData();
                            }
                          },
                          cells: [
                            DataCell(Text(e.category?.name ?? "")),
                            DataCell(Text(formatNumber(e.amount))),
                            DataCell(Text(e.category?.type ?? "")),
                            DataCell(Text(e.status.name)),
                            DataCell(Text(e.createdAt.toIso8601String())),
                          ]))
                  .toList() ??
              [],
        ),
      ),
    ));
  }
}
