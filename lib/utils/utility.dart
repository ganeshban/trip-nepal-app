import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utils/constraint.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DialogAction { yes, no, ok }

enum DialogType { okOnly, yesno }

enum SnackbarAction { ok }

// enum Size { xsm, sm, m, x, xl, xxl }

class DialogMessage {
  late DialogAction dialogresult;
  static void show(
    BuildContext context,
    String body,
    DialogType dialogtype,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            height: (MediaQuery.of(context).size.height / 2.2),
            width: (MediaQuery.of(context).size.width / 2.6),
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(20.0)),
            child: Column(
              children: <Widget>[
                Container(
                  height: MediaQuery.of(context).size.height / 6.32,
                  decoration: const BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.0),
                          topRight: Radius.circular(20.0))),
                  child: const Center(
                      child: FlutterLogo(
                    size: 80.0,
                  )),
                ),
                const Padding(padding: EdgeInsets.only(top: 8.0)),
                Container(
                  padding: const EdgeInsets.all(8.0),
                  height: MediaQuery.of(context).size.height / 5.14,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          body,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18.0,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20.0),
                          bottomRight: Radius.circular(20.0))),
                  child: Row(
                    //crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      dialogtype == DialogType.okOnly
                          ? MaterialButton(
                              onPressed: () {
                                DialogAction.ok;
                                Navigator.of(context).pop();
                              },
                              child: const Text("Ok",
                                  style: TextStyle(
                                      fontSize: 25.0, color: Colors.teal)),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: <Widget>[
                                MaterialButton(
                                  onPressed: () {
                                    DialogAction.yes;
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text(
                                    "Yes",
                                    style: TextStyle(
                                        fontSize: 25.0, color: Colors.teal),
                                  ),
                                ),
                                MaterialButton(
                                  onPressed: () {
                                    DialogAction.no;
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text(
                                    "No",
                                    style: TextStyle(
                                        fontSize: 25.0, color: Colors.teal),
                                  ),
                                )
                              ],
                            ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    // return dialogresult;
  }
}

class ConvertNumber {
  late String str;
  late String tmp;
  // late double i;
  late int j;

  String _one(int i) {
    switch (i) {
      case 9:
        str = "$str Nine";
        break;
      case 8:
        str = "$str Eight";
        break;
      case 7:
        str = "$str Seven";
        break;
      case 6:
        str = "$str Six";
        break;
      case 5:
        str = "$str Five";
        break;
      case 4:
        str = "$str Four";
        break;
      case 3:
        str = "$str Three";
        break;
      case 2:
        str = "$str Two";
        break;
      case 1:
        str = "$str One";
        break;
    }
    return str;
  }

  String _tens(int i) {
    switch (i) {
      case 90:
      case 91:
      case 92:
      case 93:
      case 94:
      case 95:
      case 96:
      case 97:
      case 98:
      case 99:
        str = "$str Ninety";
        _one(i % 10);
        break;
      case 80:
      case 81:
      case 82:
      case 83:
      case 84:
      case 85:
      case 86:
      case 87:
      case 88:
      case 89:
        str = "$str Eighty";
        _one(i % 10);
        break;
      case 70:
      case 71:
      case 72:
      case 73:
      case 74:
      case 75:
      case 76:
      case 77:
      case 78:
      case 79:
        str = "$str Seventy";
        _one(i % 10);
        break;
      case 60:
      case 61:
      case 62:
      case 63:
      case 64:
      case 65:
      case 66:
      case 67:
      case 68:
      case 69:
        str = "$str Sixty";
        _one(i % 10);
        break;
      case 50:
      case 51:
      case 52:
      case 53:
      case 54:
      case 55:
      case 56:
      case 57:
      case 58:
      case 59:
        str = "$str Fifty";
        _one(i % 10);
        break;
      case 40:
      case 41:
      case 42:
      case 43:
      case 44:
      case 45:
      case 46:
      case 47:
      case 48:
      case 49:
        str = "$str Fourty";
        _one(i % 10);
        break;
      case 30:
      case 31:
      case 32:
      case 33:
      case 34:
      case 35:
      case 36:
      case 37:
      case 38:
      case 39:
        str = "$str Thirty";
        _one(i % 10);
        break;
      case 20:
      case 21:
      case 22:
      case 23:
      case 24:
      case 25:
      case 26:
      case 27:
      case 28:
      case 29:
        str = "$str Twenty";
        _one(i % 10);
        break;
      case 19:
        str = "$str Nineeen";
        break;
      case 18:
        str = "$str Eighteen";
        break;
      case 17:
        str = "$str Seventeen";
        break;
      case 16:
        str = "$str Sixteen";
        break;
      case 15:
        str = "$str Fifteen";
        break;
      case 14:
        str = "$str Fourteen";
        break;
      case 13:
        str = "$str Thirteen";
        break;
      case 12:
        str = "$str Twelve";
        break;
      case 11:
        str = "$str Eleven";
        break;
      case 10:
        str = "$str Ten";
        break;
      default:
        str = str + _one(i);
    }
    return str;
  }

  String _hundred(int i) {
    int val = (i / 100).floor();
    str = str + _tens(val);
    str = "$str Hundred";
    str = str + toEng(i - val * 100);
    return str;
  }

  String _Thousand(int i) {
    int val = (i / 100).floor();
    str = str + _tens(val);

    str = str + toEng(i - val * 100);
    return str;
  }

  String toEng(int number) {
    int val = 0;
    tmp = number.toString();
    str = '';
    switch (tmp.length) {
      case 14:
        str = "";
        break;
      case 12:
      case 13:
        _tens(number);
        str = " Kharba";
        toEng(number - (number % 1000000000000) * 100000000000);
        break;
      case 10:
      case 11:
        _tens(number);
        str = " Arba";
        toEng(number - (number % 10000000000) * 1000000000);
        break;
      case 8:
      case 9:
        _tens(number);
        str = " Carod";
        toEng(number - (number % 100000000) * 10000000);
        break;
      case 6:
      case 7:
        val = (number / 100000).floor();
        str = str + _tens(val);
        str = "$str Thousand ";
        str = str + toEng(number - val * 100000);
        break;
      case 5:
      case 4:
        val = (number / 1000).floor();
        str = str + _tens(val);
        str = "$str Thousand ";
        str = str + toEng(number - val * 1000);
        break;
      case 3:
        str = str + _hundred(number);
        break;
      case 2:
        val = (number / 10).floor() * 10;
        str = str + _tens(number);
      case 1:
        str = str + _one(number);
        break;
      case 0:
        str = "Zero";
        break;
    }
    return str;
  }
}

class Variables {
  static double maxTransLimit = 200000.0;
  static double minTransLimit = 20.0;
  static double todaysAmt = 0.0;
  static double totalDep = 0.0;
  static double totalWith = 0.0;
  static double totalLoan = 0.0;
  static bool printBill = false;
  static String orgName = "Abc Company And Pra. Ltd.";
  static String orgAddress = "Gaindakot-8, Nawalparasi";
  static String userName = "123";
  static int userID = 1;
  static String userFullName = "Ganesh Ban I";
  static String todayDate = "2076-01-22";
  static int rptTabIndex = 0;
}

showSnackBar(BuildContext context, String data) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(data),
    ),
  );
}

getpage(BuildContext context, String routeName,
    {bool replacedPage = false, Object? param}) {
  if (replacedPage) {
    Navigator.popAndPushNamed(context, routeName, arguments: param);
  } else {
    Navigator.of(context).pushNamed(routeName, arguments: param);
  }
}

popPage(BuildContext context) => Navigator.of(context).pop();

Future<void> setLocalData({required String key, required String value}) async {
  final Future<SharedPreferences> pref0 = SharedPreferences.getInstance();
  final SharedPreferences pref = await pref0;
  await pref.setString(key, value);
}

Future<String?> getLocalData(
    {required String key, bool killAfterUsed = true}) async {
  final Future<SharedPreferences> pref0 = SharedPreferences.getInstance();
  SharedPreferences pref = await pref0;
  String data = pref.getString(key) ?? '';
  if (killAfterUsed) {
    await pref.remove(key);
  }
  return data;
}

Widget card({
  Widget? child,
  double? elevation,
  Color? backgroudColor,
  Color? shadowColor = alternativeForeColor,
  double? borderRadius,
  double? padding,
  Function()? onTap,
  Function()? onDblTap,
  Function()? onLongPress,
  Color? splaceColor = alternativeForeColor,
}) {
  return Material(
    color: backgroudColor ?? alternativeBackColor,
    borderRadius: BorderRadius.circular(
      borderRadius ?? 20.0,
    ),
    shadowColor: shadowColor,
    elevation: elevation ?? 0.0,
    child: InkWell(
      onTap: onTap,
      onDoubleTap: onDblTap,
      onLongPress: onLongPress,
      splashColor: splaceColor,
      child: Padding(
        padding: EdgeInsets.all(padding ?? gDefaultPadding),
        child: child,
      ),
    ),
  );
}

class MyTextBox extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final TextInputType textInputType;
  final bool isPassword;
  final bool enabled;
  final bool hasBorder;
  final String? label;
  final IconData? icon;
  final Iterable<String>? hintList;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTap;

  const MyTextBox({
    super.key,
    this.controller,
    this.hintText,
    this.textInputType = TextInputType.text,
    this.label,
    this.enabled = true,
    this.isPassword = false,
    this.hasBorder = false,
    this.icon,
    this.hintList,
    this.focusNode,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.onTap,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final inputBorder = OutlineInputBorder(
      borderSide: Divider.createBorderSide(context),
    );
    const textStyle = TextStyle(color: primaryForeColor);
    final prefixIcon = Icon(icon, color: primaryForeColor);
    return TextField(
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      onTap: onTap,
      controller: controller,
      obscureText: isPassword,
      keyboardType: textInputType,
      enabled: enabled,
      autofillHints: hintList,
      focusNode: focusNode,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      style: textStyle,
      decoration: InputDecoration(
          hintText: hintText,
          hintStyle: textStyle,
          label: label == null ? null : Text(label!, style: textStyle),
          prefixIcon: !hasBorder ? null : prefixIcon,
          icon: hasBorder || icon == null ? null : prefixIcon,
          border: hasBorder ? inputBorder : null,
          focusedBorder: hasBorder ? inputBorder : null,
          enabledBorder: hasBorder ? inputBorder : null,
          filled: false,
          contentPadding: const EdgeInsets.all(gDefaultPadding),
          suffix: suffix),
    );
  }
}

Widget listData(String listTitle, String data, {bool isEnble = false}) {
  return CupertinoListTile(
    title: label(listTitle),
    additionalInfo: label(data),
  );
}

Text label(String text) {
  return Text(
    text,
    style: const TextStyle(
        color: primaryForeColor,
        fontSize: fontSizeXSM,
        overflow: TextOverflow.ellipsis),
  );
}

TextStyle fontStyle({
  Color color = primaryForeColor,
  double? size,
}) {
  return TextStyle(color: color, fontSize: size);
}

class MyButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Widget? icon;
  final Color? foregroundColor;
  final ButtonStyle? buttonStyle;
  final BorderSide? borderSide;
  final TextStyle? textStyle;
  final VoidCallback onPressed;
  final VoidCallback? onLongPressed;

  const MyButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.onLongPressed,
      this.backgroundColor,
      this.foregroundColor,
      this.textStyle,
      this.buttonStyle,
      this.borderSide,
      this.icon});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      onLongPress: onLongPressed,
      style: buttonStyle ??
          OutlinedButton.styleFrom(
            backgroundColor: backgroundColor ?? Colors.transparent,
            foregroundColor: foregroundColor ?? gForegroundColor,
            side: borderSide ??
                BorderSide(
                  color: foregroundColor ?? backgroundColor ?? gForegroundColor,
                ),
            textStyle: textStyle ??
                const TextStyle(
                  fontSize: fontSizeXSM,
                  fontWeight: FontWeight.bold,
                ),
          ),
      label: Text(text),
      icon: icon ?? icon,
    );
  }
}

AppBar myAppBar(String title) {
  return AppBar(
    title: label(title),
  );
}

PreferredSizeWidget _myAppBar(AppBar appBar) {
  return AppBar(
    title: appBar.title,
    actions: appBar.actions,
    actionsIconTheme: appBar.actionsIconTheme,
    automaticallyImplyLeading: appBar.automaticallyImplyLeading,
    backgroundColor: Colors.transparent,
    bottom: appBar.bottom,
    bottomOpacity: appBar.bottomOpacity,
    centerTitle: appBar.centerTitle,
    clipBehavior: appBar.clipBehavior,
    elevation: appBar.elevation,
    excludeHeaderSemantics: appBar.excludeHeaderSemantics,
    flexibleSpace: appBar.flexibleSpace,
    forceMaterialTransparency: appBar.forceMaterialTransparency,
    foregroundColor: appBar.foregroundColor,
    iconTheme: appBar.iconTheme,
    key: appBar.key,
    leading: appBar.leading,
    leadingWidth: appBar.leadingWidth,
    notificationPredicate: appBar.notificationPredicate,
    primary: appBar.primary,
    scrolledUnderElevation: appBar.scrolledUnderElevation,
    shadowColor: appBar.shadowColor,
    shape: appBar.shape,
    surfaceTintColor: appBar.surfaceTintColor,
    systemOverlayStyle: appBar.systemOverlayStyle,
    titleSpacing: appBar.titleSpacing,
    titleTextStyle: appBar.titleTextStyle,
    toolbarHeight: appBar.toolbarHeight,
    toolbarOpacity: appBar.toolbarOpacity,
    toolbarTextStyle: appBar.toolbarTextStyle,
  );
}

Widget page({required Widget body, AppBar? appbar}) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: gGradientColor,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: appbar != null ? _myAppBar(appbar) : null,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: gDefaultPadding),
          child: SingleChildScrollView(child: body),
        ),
      ),
    ),
  );
}
