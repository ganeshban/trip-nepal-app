import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../utils/constraint.dart';
import '../utils/utility.dart';

class Settingpage extends StatefulWidget {
  const Settingpage({super.key});

  @override
  State<Settingpage> createState() => _SettingpageState();
}

class _SettingpageState extends State<Settingpage> {
  bool chkboxstate = Variables.printBill;

  @override
  Widget build(BuildContext context) {
    return page(
      body: card(
        child: StaggeredGrid.count(
          crossAxisCount: 1,
          mainAxisSpacing: gDefaultPadding,
          crossAxisSpacing: gDefaultPadding,
          children: <Widget>[
            listData("Orginazation Name", Variables.orgName),
            listData("Orginazation Address", Variables.orgAddress),
            MyTextBox(
                controller: txtMinAmt,
                textInputType: TextInputType.number,
                label: "Min Amount"),
            MyTextBox(
                controller: txtMaxAmt,
                textInputType: TextInputType.number,
                label: "Max Amount"),
            CheckboxListTile(
              // onChanged: (bool chk) {
              //   setState(() {
              //     chkboxstate = chk;
              //   });
              // },
              onChanged: (value) {},
              value: chkboxstate,
              title: const Text("Print Bill"),
            ),
            MyButton(
                onPressed: () {
                  showSnackBar(context, comingSoonText);
                },
                text: "Clear Data")
          ],
        ),
      ),
    );
  }
}

TextEditingController txtMinAmt =
    TextEditingController(text: Variables.minTransLimit.toString());
TextEditingController txtMaxAmt =
    TextEditingController(text: Variables.maxTransLimit.toString());
