import 'package:fitness_tracker/constants/colors.dart';
import 'package:fitness_tracker/data/side_menu_data.dart';
import 'package:flutter/material.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({super.key});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  // index tracker
  int selectedIndex = 0;

  final sideMenuData = SideMenudata();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 80),
      color: backgroundColor,
      child: ListView.builder(
        itemCount: sideMenuData.sideMenu.length,
        itemBuilder: (context, index) {
          return _sideMenuList(sideMenuData, index);
        },
      ),
    );
  }

  Widget _sideMenuList(SideMenudata sideMenudata, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
          
        });
      },
      child: Container(

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: selectedIndex == index ? sectionColor:Colors.transparent,
        ),
        margin: EdgeInsets.symmetric(vertical: 5),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Icon(sideMenudata.sideMenu[index].icon, color: selectedIndex == index ? blackColor:greycolor),

              SizedBox(width: 20),
              Text(
                sideMenudata.sideMenu[index].title,

                style: TextStyle(color: selectedIndex == index ? blackColor:greycolor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
