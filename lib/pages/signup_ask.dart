import 'package:flutter/material.dart';
import 'package:trip_nepal/utils/constraint.dart';

import '../utils/utility.dart';

class SignUpOptionsPage extends StatelessWidget {
  const SignUpOptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return page(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // App Logo or Icon
          const Icon(
            Icons.account_circle_rounded,
            size: 100,
            color: Colors.white,
          ),
          const SizedBox(height: 40),

          // Welcome Text
          const Text(
            "Welcome to tripNepal",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fontSizeXXL,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Choose an option to get started",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 40),

          // Sign up with Email Button
          MyButton(
            icon: const Icon(Icons.email),
            text: "Sign up with Email",
            onPressed: () {
              // getpage(context, routeLoginByEmail);
              showSnackBar(context, comingSoonText);
            },
          ),

          // Sign up with Phone Button
          MyButton(
            icon: const Icon(Icons.phone),
            text: "Sign up with Phone",
            onPressed: () {
              getpage(context, routeLoginByPhone);
            },
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MyButton(
                icon: const Icon(Icons.facebook),
                text: "Facebook",
                backgroundColor: Colors.blue.shade800,
                onPressed: () {
                  showSnackBar(context, comingSoonText);
                },
              ),
              MyButton(
                icon: const Icon(Icons.g_mobiledata),
                text: "Google",
                backgroundColor: Colors.redAccent,
                onPressed: () {
                  showSnackBar(context, comingSoonText);
                },
              ),
              // Sign up with Twitter Button
              MyButton(
                icon: const Icon(Icons.alternate_email),
                text: "Twitter",
                backgroundColor: Colors.lightBlueAccent,
                onPressed: () {
                  showSnackBar(context, comingSoonText);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
