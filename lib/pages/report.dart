import 'package:flutter/material.dart';
import '../utils/utility.dart';

class Report extends StatefulWidget {
  const Report({super.key});

  @override
  State<StatefulWidget> createState() => _ReportState();
}

class _ReportState extends State<Report> with SingleTickerProviderStateMixin {
  late TabController _tb;

  @override
  void initState() {
    super.initState();
    _tb = TabController(
        vsync: this, initialIndex: Variables.rptTabIndex, length: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Report Page [${Variables.todayDate}]"),
        bottom: TabBar(
          controller: _tb,
          indicatorColor: Colors.teal,
          tabs: const <Widget>[
            Tab(text: "Report"),
            Tab(text: "Statement"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tb,
        children: const <Widget>[
          ReportPage(),
          StatementPage(),
        ],
      ),
    );
  }
}

//--------------------------------------------------------------------
class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: <Widget>[
          Text(
            "Report  Page ",
            style: TextStyle(fontSize: 25.0),
          )
        ],
      ),
    );
  }
}

//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------

class StatementPage extends StatefulWidget {
  const StatementPage({super.key});

  @override
  State<StatementPage> createState() => _StatementPageState();
}

class _StatementPageState extends State<StatementPage> {
  TextEditingController txtdata = TextEditingController();

  String data = "Report Page";

  @override
  Widget build(BuildContext context) {
    return Text(data);
  }
}
