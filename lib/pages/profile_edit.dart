import 'package:flutter/material.dart';
import '../utils/utility.dart';

class ProfileEdit extends StatefulWidget {
  const ProfileEdit({super.key});

  @override
  State<ProfileEdit> createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {
  @override
  Widget build(BuildContext context) {
    return page(
      body: Column(
        children: <Widget>[
          basicInfoSection(),
          const SizedBox(height: 20),
          contactDetailSection(),
          const SizedBox(height: 20),
          MyButton(
            onPressed: () => onSave(context),
            text: "Save",
          ),
        ],
      ),
    );
  }

  TextEditingController txtDep = TextEditingController();
  TextEditingController txtwith = TextEditingController();

  static const double balance = 2000;
  static const double avaiableBalance = 2000;
  static const String accountName = "Ganesh Ban";
  static const String accountNumber = "13-0098649124-00";

  Widget contactDetailSection() {
    return card(
      child: Column(
        children: <Widget>[
          label("Contact Information"),
          const Divider(),
          MyTextBox(
              controller: txtDep,
              label: "Phone",
              onChanged: (p0) => txtwith.text = "0"),
          MyTextBox(
              controller: txtwith,
              label: "Email",
              onChanged: (p0) => txtDep.text = "0"),
        ],
      ),
    );
  }

  Widget basicInfoSection() {
    return card(
      child: Column(
        children: <Widget>[
          label("General Information"),
          const Divider(),
          listData("Account Number", accountNumber),
          listData("Account Name", accountName),
          listData("Balance Rs.", balance.toString()),
          listData("Available Balance Rs.", avaiableBalance.toString()),
        ],
      ),
    );
  }

  void onSave(BuildContext context) {
    if (txtDep.text.isEmpty || txtwith.text.isEmpty) {
      showSnackBar(context, "Filds are blank. Please Ensure that.");
    } else if (double.parse(txtDep.text) + double.parse(txtwith.text) >
        Variables.maxTransLimit) {
      showSnackBar(context, "Transaction Amount is too high");
    } else if (double.parse(txtDep.text) + double.parse(txtwith.text) <
        Variables.minTransLimit) {
      showSnackBar(context, "Transaction Amount is too Low");
    } else if (double.parse(txtwith.text) > avaiableBalance) {
      showSnackBar(context, "Withdraw Amount is more then minimum Amount.");
    } else if (double.parse(txtwith.text) > Variables.todaysAmt) {
      showSnackBar(context, "You Wallet is not sufficient.");
    } else {
      if (double.parse(txtDep.text) > 0) {
        Variables.todaysAmt = Variables.todaysAmt + double.parse(txtDep.text);
        Variables.totalDep = Variables.totalDep + double.parse(txtDep.text);
      } else {
        Variables.todaysAmt = Variables.todaysAmt - double.parse(txtwith.text);
        Variables.totalWith = Variables.totalWith + double.parse(txtwith.text);
      }
      showSnackBar(context, "Transaction is Saved !!!");
      popPage(context);
    }
  }
}
