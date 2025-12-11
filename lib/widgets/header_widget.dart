import 'package:fitness_tracker/constants/colors.dart';
import 'package:fitness_tracker/utils/responsive.dart';
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = Responsive.isDesktop(context);
    return Row(
      children: [
        if (!isDesktop)
          GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },

            child: Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: Icon(Icons.menu, color: greycolor, size: 25),
            ),
          ),
        Expanded(
          child: TextField(
            style: TextStyle(color: greycolor),
            decoration: InputDecoration(
              filled: true,
              fillColor: cardBgColor,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),

              labelStyle: TextStyle(color: greycolor),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Theme.of(context).primaryColor),
              ),

              contentPadding: EdgeInsets.symmetric(vertical: 5),
              hintText: "Search",
              hintStyle: TextStyle(color: greycolor),

              prefixIcon: Icon(Icons.search, color: greycolor, size: 21),
            ),
          ),
        ),

        // show summery page if the screen size is not a desktop size
        if (!isDesktop)
          InkWell(
            onTap: () {
              Scaffold.of(context).openEndDrawer();
            },
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),

                child: Image.asset("assets/images/avatar.jpg", width: 40),
              ),
            ),
          ),
      ],
    );
  }
}
