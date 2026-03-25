import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:trip_nepal/services/api_services.dart';

const int webScreenSize = 600;
const String apiBaseURL = "http://localhost:8080/rest/api/v1/";
ApiServices apiServices = ApiServices(apiBaseURL);
const String comingSoonText =
    "We're working hard to bring this feature ASAP. Keep exploring other feature.";

enum ColorType { primary, secondary, alternative }

const Color gForegroundColor = primaryForeColor;
const Color gBackgroundColor = primaryBackColor;
const List<Color> gGradientColor = [
  primaryBackColor,
  secondaryBackColor,
  CupertinoColors.lightBackgroundGray,
];

const Color primaryForeColor = Colors.white;
const Color secondaryForeColor = Colors.white70;
const Color alternativeForeColor = Colors.white70;

const Color primaryBackColor = Colors.deepPurple;
const Color secondaryBackColor = Colors.teal;
const Color alternativeBackColor = Colors.black45;
const double scaleFactor = 1.1;
const double gDefaultPadding = 10;
const double fontSizeXXL = 28 * scaleFactor;
const double fontSizeXL = 25 * scaleFactor;
const double fontSizeL = 22 * scaleFactor;
const double fontSizeX = 20 * scaleFactor;
const double fontSizeM = 18 * scaleFactor;
const double fontSizeSM = 14 * scaleFactor;
const double fontSizeXSM = 12 * scaleFactor;

const String routeLogin = '/login';
const String routeLoginByPhone = '/loginbyphone';
const String routeLoginByEmail = '/loginbyemail';
const String routeOTPVerification = '/otpverification';
const String routeUserProfile = '/user/profile';
const String routeSignUp = '/signup';
const String routeHome = '/home';
const String routeLoan = '/loan';
const String routeSaving = '/saving';
const String routeSetting = '/setting';
const String routeStatement = '/statement';
const String routeReport = '/report';
const String routeLoadUser = '/loaduser';
const String routeDashbord = '/dashbord';
const String routeSearch = '/search';
const String routeSignupAsk = '/signup-ask';
const String routeLocation = '/location';
