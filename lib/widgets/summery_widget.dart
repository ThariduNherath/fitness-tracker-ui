import 'package:fitness_tracker/constants/colors.dart';
import 'package:fitness_tracker/utils/responsive.dart';
import 'package:fitness_tracker/widgets/pie_chart.dart';
import 'package:fitness_tracker/widgets/sheduled_widget.dart';
import 'package:fitness_tracker/widgets/summery_details.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Summery extends StatefulWidget {
  const Summery({super.key});

  @override
  State<Summery> createState() => _SummeryState();
}

class _SummeryState extends State<Summery> {
  @override
  Widget build(BuildContext context) {

    final bool isDesktop = Responsive.isDesktop(context);
    return Container(
      decoration: BoxDecoration(color: !isDesktop ? cardBgColor : null),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            PieChartCard(),

            Text(
              "Summery ",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: greycolor,
              ),
            ),

            SizedBox(height: 16),

            SummeryDetails(),
            SizedBox(height: 30),
            SheduledWidget(),
          ],
        ),
      ),
    );
  }
}
