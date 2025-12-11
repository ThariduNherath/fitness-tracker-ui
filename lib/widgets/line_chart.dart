import 'package:fitness_tracker/constants/colors.dart';
import 'package:fitness_tracker/data/line_chart_data.dart';
import 'package:fitness_tracker/widgets/custom_card.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LineChartcard extends StatelessWidget {
  const LineChartcard({super.key});

  //line chart data

  @override
  Widget build(BuildContext context) {
    final data = LineData();

    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            "Steps Overview",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: greycolor,
            ),
          ),

          SizedBox(height: 20),

          AspectRatio(
            aspectRatio: 16 / 6,
            child: LineChart(
              LineChartData(
                lineTouchData: LineTouchData(handleBuiltInTouches: true),

                titlesData: FlTitlesData(
                  //remove the rightside titles
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  //remove the  topside title
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  //bottom side titles
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1, // keep small so we can filter
                      getTitlesWidget: (double value, TitleMeta meta) {
                        // Only draw title if this exact key exists in bottomTitle
                        if (data.bottomTitle.containsKey(value.toInt())) {
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              data.bottomTitle[value.toInt()]!,
                              style: TextStyle(fontSize: 12, color: greycolor),
                            ),
                          );
                        } else {
                          return const SizedBox(); // hide all other ticks
                        }
                      },
                    ),
                  ),

                  //leftside titles
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 40,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return data.leftTitle[value.toInt()] != null
                            ? Text(
                                data.leftTitle[value.toInt()].toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: greycolor,
                                ),
                              )
                            : SizedBox();
                      },
                    ),
                  ),
                ),

                borderData: FlBorderData(show: false),

                lineBarsData: [
                  LineChartBarData(
                    color: sectionColor,
                    barWidth: 2.5,
                    belowBarData: BarAreaData(
                      show: true, // important
                      gradient: LinearGradient(
                        colors: [
                          sectionColor.withOpacity(0.5),
                          Colors.transparent,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),

                    dotData: FlDotData(show: false),

                    spots: data.spots,
                  ),
                ],
                minX: 0,
                maxX: 120,
                minY: 0,
                maxY: 100,
              ),


            ),
          ),
        ],
      ),
    );
  }
}
