import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trip_nepal/services/api_services.dart';
import 'package:trip_nepal/services/user_services.dart';
import 'package:trip_nepal/utils/constraint.dart';
import 'package:trip_nepal/utils/utility.dart';

class LoginByPhone extends StatefulWidget {
  final String type;

  const LoginByPhone({super.key, this.type = "phone"});

  @override
  State<LoginByPhone> createState() => _LoginByPhoneState();
}

class _LoginByPhoneState extends State<LoginByPhone> {
  final TextEditingController _phoneController = TextEditingController();

  final UserServices services = UserServices(apiServices);

  late Future<Result<String>> response = Future.value(Result.success("data"));

  void requestOTP(BuildContext context) async {
    if (_phoneController.text == "") {
      showSnackBar(context, "please enter your ${widget.type}");
      return;
    }
    if (widget.type == "phone") {
      if (_phoneController.text.length != 10) {
        showSnackBar(context, "please provide right phone number");
        return;
      }
    }
    var res = services.requestOTP(_phoneController.text);
    res.then(
      (otp) {
        if (otp.error != null) {
          showSnackBar(context, otp.error!.message);
          return;
        }
        getpage(context, routeOTPVerification,
            param: {"type": widget.type, "value": _phoneController.text});
      },
    );
  }

  String formatMobileNumber(String number) {
    // Remove non-digit characters
    String digitOnly = number.replaceAll(RegExp(r'\D'), '');
    String digit = "";
    if (digitOnly.isNotEmpty && digitOnly.length < 3) {
      digit = '(${digitOnly.substring(0, min(4, digitOnly.length))}';
    }
    if (digitOnly.length == 3) {
      digit = '($digitOnly) ';
    }
    if (digitOnly.length == 6) {
      digit =
          '(${digitOnly.substring(0, 3)}) ${digitOnly.substring(3, min(6, digitOnly.length))}-';
    }
    if (digitOnly.length == 10) {
      digit =
          '(${digitOnly.substring(0, 3)}) ${digitOnly.substring(3, 6)}-${digitOnly.substring(6)}';
    }
    if (digit == "") {
      digit = number;
    }
    return digit;
  }

  @override
  Widget build(BuildContext context) {
    return page(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // App Icon or Logo
              Icon(
                widget.type == "phone" ? Icons.phone_android : Icons.email,
                size: 100,
                color: Colors.white,
              ),
              const SizedBox(height: 40),

              // Welcome Text
              const Text(
                "Hello There!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Enter your ${widget.type}  to continue",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 40),

              // Phone Number Input
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (value) {
                    if (widget.type == "phone") {
                      _phoneController.text = formatMobileNumber(value);
                    }
                  },
                  controller: _phoneController,
                  keyboardType: widget.type == "phone"
                      ? TextInputType.phone
                      : TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Enter your ${widget.type} ",
                    hintStyle: const TextStyle(color: Colors.black38),
                    prefixIcon: Icon(
                        widget.type == "phone" ? Icons.phone : Icons.email,
                        color:
                            widget.type == "phone" ? Colors.blueAccent : null),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              FutureBuilder(
                future: response,
                builder: (context, builder) {
                  if (builder.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: primaryForeColor,
                      ),
                    );
                  } else {
                    return MyButton(
                      text: "Continue",
                      onPressed: () {
                        requestOTP(context);
                      },
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
