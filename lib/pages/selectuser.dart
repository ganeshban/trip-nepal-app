import 'package:flutter/material.dart';
import '../utils/constraint.dart';
import '../utils/utility.dart';

class LoadUser extends StatefulWidget {
  const LoadUser({super.key});

  @override
  State<LoadUser> createState() => _LoadUserState();
}

class _LoadUserState extends State<LoadUser> {
  String userName = "";
  String host = "localhost:8080/userdata";
  @override
  Widget build(BuildContext context) {
    String url = "$host/$userName";
    return Scaffold(
        appBar: AppBar(title: const Text("Load Users")),
        backgroundColor: primaryBackColor,
        body: Column(children: [
          card(
            child: Column(
              children: [
                MyTextBox(
                  label: "User Name",
                  hintText: "Enter Your user name from system",
                  onChanged: (value) {
                    userName = value;
                    setState(() {});
                  },
                ),
                MyTextBox(
                  // label: "Host",

                  hintText: url,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          card(
            child: const Center(
              child: Text('Fetch Records from server'),
            ),
          )
        ]));
  }
}
