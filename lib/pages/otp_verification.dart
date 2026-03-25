import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trip_nepal/services/api_services.dart';
import 'package:trip_nepal/services/exceptions.dart';
import 'package:trip_nepal/services/user_services.dart';
import 'package:trip_nepal/utils/constraint.dart';
import 'package:trip_nepal/utils/utility.dart';

class OTPVerificationPage extends StatefulWidget {
  const OTPVerificationPage({super.key});

  @override
  State<OTPVerificationPage> createState() => _OTPVerificationPageState();
}

class _OTPVerificationPageState extends State<OTPVerificationPage> {
  final TextEditingController _otpController = TextEditingController();

  final UserServices services = UserServices(apiServices);
  late Future<Result<ApiResponse>>? response;
  Map<String, String>? args;

  String type = "";

  String value = "";

  void verifyOTP(BuildContext context) {
    response = services.verifyOTP(_otpController.text, args!["value"]!);
    response!.then((res) {
      if (res.error != null) {
        MyException msg = res.error as MyException;

        showSnackBar(context, msg.message);
        return;
      }
      int status = res.data!.status!.last as int;
      String message = res.data!.data as String;
      if (status == HttpStatus.unauthorized) {
        popPage(context);
        popPage(context);
        getpage(context, routeHome, replacedPage: true);
        return;
      }
      if (status >= 400) {
        showSnackBar(context, message);
        return;
      }
      getpage(context, routeHome);
    }).catchError((e, s) {
      showSnackBar(context, e);
    });
  }

  void resendOTP() {
    services.requestOTP(args!["value"]!);
    showSnackBar(context, "OTP sent successfully. Please verify it now.");
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    type = args!["type"]!;
    if (type == "phone") {
      value = args!["value"]!.substring(8);
    } else {
      final a = args!["value"]!.split('@');
      value =
          '${a.first.substring(max(a.first.length - 2, 0), a.first.length)}@${a.last}';
    }

    return page(
      body: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Verification Icon or Logo
            const Icon(
              Icons.security,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 40),
            // Verification Prompt
            const Text(
              "OTP Verification",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "OTP sent to your $type ending with **$value",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 40),

            // OTP Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 6, // Assuming a 6-digit OTP
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                decoration: const InputDecoration(
                  hintText: "xxxxx",
                  counterText: "", // Hide character counter
                  border: InputBorder.none,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),

            const SizedBox(height: 20),
            MyButton(
              text: "Verify OTP",
              onPressed: () {
                verifyOTP(context);
              },
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text(
                  "Didn't get the code yet ?",
                  style: TextStyle(color: Colors.white),
                ),
                TextButton(
                  onPressed: () {
                    resendOTP();
                  },
                  child: const Text(
                    "Resend Code",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
