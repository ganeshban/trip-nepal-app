import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../utils/constraint.dart';
import '../utils/utility.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<StatefulWidget> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  void gotoCollectorpage(String title) {
    getpage(context, routeLoadUser);
  }

  Widget myItems(
      {IconData? icon,
      String? title,
      Color? color,
      Function()? onTap,
      String? subtitle}) {
    return card(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          const SizedBox(width: 10),
          card(
            backgroudColor: color ?? primaryBackColor,
            child: icon == null
                ? null
                : Icon(
                    icon,
                    color: primaryForeColor,
                  ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null)
                Text(
                  title,
                  style: fontStyle(size: fontSizeM),
                ),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: fontStyle(size: fontSizeSM),
                )
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return page(
      appbar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: StaggeredGrid.count(
          crossAxisCount: 1,
          crossAxisSpacing: gDefaultPadding,
          mainAxisSpacing: gDefaultPadding,
          children: [
            myItems(
                title: "Dashboard",
                subtitle: "View overall information of todays ",
                icon: Icons.dashboard,
                color: Colors.pinkAccent,
                onTap: () => getpage(context, routeDashbord)),
            myItems(
                title: "Transaction",
                subtitle: "Start a new transaction",
                icon: Icons.attach_money,
                color: Colors.blue,
                onTap: () => getpage(context, routeLoan)),
            myItems(
                title: "Report",
                subtitle: "get a various kind of report ",
                icon: Icons.format_align_left,
                color: Colors.teal,
                onTap: () => getpage(context, routeUserProfile)),
            myItems(
                title: "Statement",
                subtitle: "get the statement of an account",
                icon: Icons.format_align_left,
                color: Colors.teal,
                onTap: () => getpage(context, routeReport)),
            myItems(
                title: "Setting",
                subtitle: "System Setting, you can view and change",
                icon: Icons.settings,
                color: Colors.pinkAccent,
                onTap: () => getpage(context, routeSetting)),
            myItems(
                title: "LOG OUT",
                subtitle: "",
                icon: Icons.logout,
                color: Colors.blue,
                onTap: () => getpage(context, routeLogin, replacedPage: true)),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
            myItems(
              title: "Login By Phone",
              subtitle: "System Setting, you can view and change",
              icon: Icons.settings,
              color: Colors.pinkAccent,
              onTap: () => getpage(context, routeLoginByPhone),
            ),
          ],
        ),
      ),
    );
  }
}
