import 'package:flutter/material.dart';
import '../utils/constraint.dart';
import '../utils/utility.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class Loanpage extends StatefulWidget {
  const Loanpage({super.key});

  @override
  State<StatefulWidget> createState() => _LoanpageState();
}

TextEditingController txtdata = TextEditingController(text: payableAmt);

const String accountName = "Ganesh Ban";
const String accountNumber = "13-052125612-092";
const String dueAmt = "5000";
const String overDueAmt = "0";
const String penalAmt = "0";
const String interestAmt = "528";
const String discountAmt = "0";
const String installmentAmt = "280";
const String payableAmt = "500";

Widget transactionSection() {
  return card(
    child: Column(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        label("Transacion"),
        const Divider(),
        const SizedBox(height: 20),
        MyTextBox(controller: txtdata, label: "Loan Amount :"),
      ],
    ),
  );
}

Widget saveButton(BuildContext context) {
  return MyButton(
      onPressed: () {
        if (txtdata.text.isEmpty) {
          DialogMessage.show(context, "Filds are blank. Please Ensure that.",
              DialogType.okOnly);
        } else if (double.parse(txtdata.text) > Variables.maxTransLimit) {
          DialogMessage.show(
              context, "Transaction Amount is too high", DialogType.okOnly);
        } else if (double.parse(txtdata.text) < Variables.minTransLimit) {
          DialogMessage.show(
              context, "Transaction Amount is too Low", DialogType.okOnly);
        } else if (double.parse(txtdata.text) > double.parse(txtdata.text)) {
          DialogMessage.show(
              context,
              "Withdraw Amount is more then minimum Amount.",
              DialogType.okOnly);
        } else {
          Variables.totalLoan =
              Variables.totalLoan + double.parse(txtdata.text);
          Variables.todaysAmt =
              Variables.todaysAmt + double.parse(txtdata.text);

          showSnackBar(context, "Transaction Save Succesfully.");
          popPage(context);
        }
      },
      text: 'Save Record');
}

Widget accountSection() {
  return card(
    child: Column(
      children: <Widget>[
        label("Account Info"),
        const Divider(),
        listData("Account Number", accountNumber),
        listData("Account Name", accountName),
        listData("Due Principle", dueAmt),
        listData("Over Due Principle", overDueAmt),
        listData("Penal Amount", penalAmt),
        listData("Interest Amount", interestAmt),
        listData("Discount Amount", discountAmt),
        listData("Installment Amount", installmentAmt),
        listData("Total Payable Amount", payableAmt),
      ],
    ),
  );
}

class _LoanpageState extends State<Loanpage> {
  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     title: const Text('Loan Collectin Page'),
    //     actions: <Widget>[
    //       IconButton(
    //         icon: const Icon(Icons.search),
    //         onPressed: () {
    //           getpage(context, routeSearch);
    //         },
    //       )
    //     ],
    //   ),
    //   backgroundColor: primaryBackColor,
    return page(
      body: StaggeredGrid.count(
        crossAxisCount: 1,
        mainAxisSpacing: gDefaultPadding,
        crossAxisSpacing: gDefaultPadding,
        children: <Widget>[
          accountSection(),
          transactionSection(),
          saveButton(context),
        ],
      ),
    );
  }
}
