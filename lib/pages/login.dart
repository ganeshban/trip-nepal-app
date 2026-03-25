import 'package:flutter/material.dart';
import '../utils/constraint.dart';
import '../utils/utility.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool hidePassword = true;
  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     // backgroundColor: primaryForeColor,
    //     elevation: 0.0,
    //     actions: <Widget>[
    //       IconButton(
    //           onPressed: () {
    //             getpage(context, routeDashbord);
    //           },
    //           icon: const Icon(Icons.home)),
    //       PopupMenuButton<String>(
    //         onSelected: (data) {
    //           getpage(context, routeLoadUser);
    //         },
    //         itemBuilder: (BuildContext context) {
    //           return MyMenuItem.option.map((String mymenu) {
    //             return PopupMenuItem<String>(
    //               value: mymenu,
    //               child: Text(mymenu),
    //             );
    //           }).toList();
    //         },
    //       )
    //     ],
    //   ),
    //   backgroundColor: primaryBackColor,
    //   // backgroundColor: primaryForeColor,
    //   body: Center(
    //     heightFactor: 1.5,
    return page(
      appbar: AppBar(
        title: label("Login Page"),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.donut_large_rounded,
              color: primaryForeColor,
            ),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                label("Login to your account"),
                const Divider(),
                const SizedBox(height: 20),
                MyTextBox(
                  textInputAction: TextInputAction.next,
                  controller: username,
                  onSubmitted: (val) =>
                      FocusScope.of(context).requestFocus(pswfocusnode),
                  hintList: const [
                    AutofillHints.username,
                    AutofillHints.newUsername
                  ],
                  label: "username",
                  icon: Icons.person,
                  hasBorder: true,
                ),
                const SizedBox(height: 20),
                MyTextBox(
                  hasBorder: true,
                  focusNode: pswfocusnode,
                  textInputAction: TextInputAction.unspecified,
                  isPassword: hidePassword,
                  controller: password,
                  onSubmitted: (a) => logIn1,
                  label: "Password",
                  icon: Icons.lock_open,
                  suffix: IconButton(
                      onPressed: () {
                        hidePassword = !hidePassword;
                        setState(() {});
                      },
                      icon: Icon(
                        !hidePassword
                            ? Icons.visibility_off_rounded
                            : Icons.visibility,
                        color: primaryForeColor,
                      )),
                ),
                const SizedBox(height: 20)
              ],
            ),
          ),
          const SizedBox(height: 40),
          MyButton(
            text: 'Sign In',
            onPressed: () => logIn1(),
          ),
        ],
      ),
    );
  }

  Future<http.Response> checkOnline() {
    return http.post(
      Uri.parse('http://localhost:8080/user/login'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'username': username.text,
        'password': password.text,
      }),
    );
  }

  void logIn() {
    checkOnline().then((value) {
      if (value.statusCode == 404) {
        DialogMessage.show(context, value.body, DialogType.okOnly);
      } else {
        getpage(context, routeHome, replacedPage: true);
      }
    });
  }

  void logIn1() {
    if (username.text == "" || password.text == "") {
      showSnackBar(context, "please enter username and password");
      return;
    }

    for (var item in users) {
      if (username.text == item.username && password.text == item.password) {
        getpage(context, routeHome, replacedPage: true, param: item);
        return;
      }
    }
    showSnackBar(context, "invalid username or password.");
  }
}

FocusNode pswfocusnode = FocusNode();
const bool isLogedin = false;
TextEditingController username = TextEditingController();
TextEditingController password = TextEditingController();

class MyMenuItem {
  static const String menu1 = 'Load Collector';

  static const List<String> option = <String>[menu1];
}

class UserList {
  int userid;
  String username;
  String password;
  String userfullname;

  UserList(
      {required this.userid,
      required this.username,
      required this.password,
      required this.userfullname});
}

var users = <UserList>[
  UserList(
      userid: 1,
      username: "123",
      password: "123",
      userfullname: "Ganesh Ban I"),
  UserList(
      userid: 2,
      username: "135",
      password: "135",
      userfullname: "Ganesh Ban II"),
  UserList(
      userid: 3,
      username: "246",
      password: "246",
      userfullname: "Ganesh Ban III"),
  UserList(
      userid: 4,
      username: "579",
      password: "579",
      userfullname: "Ganesh Ban IV"),
  UserList(
      userid: 5,
      username: "321",
      password: "321",
      userfullname: "Ganesh Ban V"),
];
