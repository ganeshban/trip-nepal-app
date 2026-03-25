import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../utils/constraint.dart';

import '../utils/utility.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<StatefulWidget> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  // a= get();
  String lblText = "Hello";
  Widget userinfo() {
    return card(
        child: Column(
      children: [
        label("User Information"),
        listData("Name:", Variables.userFullName),
        listData("User ID:", Variables.userName),
        listData("Records: ", "50 Transaction data"),
        listData("Date:", Variables.todayDate)
      ],
    ));
  }

  Widget transactionInfo() {
    return card(
        child: Column(
      children: [
        label("Transactions"),
        listData("Deposite Amount", Variables.totalDep.toString()),
        listData("Loan Amount", Variables.totalLoan.toString()),
        listData("Withdraw Amount", Variables.totalWith.toString()),
        listData("Total Collection Amount", Variables.todaysAmt.toString()),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Page'),
      ),
      backgroundColor: primaryBackColor,
      body: StaggeredGrid.count(
        crossAxisCount: 1,
        crossAxisSpacing: gDefaultPadding,
        mainAxisSpacing: gDefaultPadding,
        children: [
          userinfo(),
          transactionInfo(),
        ],
      ),
    );
  }
}
