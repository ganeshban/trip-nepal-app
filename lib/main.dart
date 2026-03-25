import 'package:flutter/material.dart';
import 'package:trip_nepal/pages/geo_location_manager.dart';
import 'package:trip_nepal/pages/login_by_phone.dart';
import 'package:trip_nepal/pages/otp_verification.dart';
import 'pages/signup_ask.dart';
import 'pages/dashboard.dart';
import 'pages/homepage.dart';
import 'pages/loanpage.dart';
import 'pages/report.dart';
import 'pages/profile_edit.dart';
import 'pages/selectuser.dart';
import 'pages/setting.dart';
import 'utils/constraint.dart';
import 'pages/login.dart';

void main() {
  runApp(
    MaterialApp(
      title: "nMobSystem", //nepolianMobileCollectionSystem
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.lime),
      home: const SignUpOptionsPage(),
      routes: <String, WidgetBuilder>{
        routeLogin: (BuildContext context) => const LoginPage(),
        routeSignupAsk: (BuildContext context) => const SignUpOptionsPage(),
        routeLoginByPhone: (BuildContext context) => const LoginByPhone(),
        routeLoginByEmail: (BuildContext context) =>
            const LoginByPhone(type: "email"),
        routeUserProfile: (BuildContext context) => const ProfileEdit(),
        routeHome: (BuildContext context) => const Homepage(),
        routeLoadUser: (BuildContext context) => const LoadUser(),
        // routeSearch: (BuildContext context) => const SearchPage(),
        routeSetting: (BuildContext context) => const Settingpage(),
        routeDashbord: (BuildContext context) => const Dashboard(),
        routeLoan: (BuildContext context) => const Loanpage(),
        routeReport: (BuildContext context) => const Report(),
        routeOTPVerification: (BuildContext context) =>
            const OTPVerificationPage(),
        routeLocation: (BuildContext context) => const LocationScreen(),
      },
    ),
  );
}
