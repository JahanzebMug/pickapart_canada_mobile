import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Data model for the bar chart.
class ChartData {
  final String day;
  final double value;
  ChartData(this.day, this.value);
}

class TotalClicksGraphMobile extends StatefulWidget {
  const TotalClicksGraphMobile({super.key});

  @override
  State<TotalClicksGraphMobile> createState() => _TotalClicksGraphMobileState();
}

class _TotalClicksGraphMobileState extends State<TotalClicksGraphMobile> {
  String selectedValue = 'Per Week';

  int activeBarIndex = 3;

  // Sample bar data for days of the week.
  final List<ChartData> barData = [
    ChartData('Mon', 15),
    ChartData('Tue', 20),
    ChartData('Wed', 25),
    ChartData('Thu', 30),
    ChartData('Fri', 18),
    ChartData('Sat', 22),
    ChartData('Sun', 28),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      width: double.infinity,
      decoration: customContainerDecoration(
        color: lightGrey,
        borderRadius: 6,
        borderColor: lightGrey,
      ),
      child: Column(
        children: [
          Padding(
            padding: AppSpacing.paddingH20V10,
            child: Row(
              children: [
                Text(
                  "Total Clicks",
                  style: AppTextStyle.bodyLargeBlack500,
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: customContainerDecoration(
                    color: Colors.grey.withOpacity(0.2),
                    borderRadius: 6,
                    borderColor: Colors.transparent,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isDense: true,
                      value: selectedValue,
                      icon: const Icon(Icons.keyboard_arrow_down, size: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedValue = newValue!;
                        });
                      },
                      items: <String>['Per Week', 'Per Month ']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: AppTextStyle.bodyLargeBlack500,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              width: 600,
              child: SfCartesianChart(
                plotAreaBorderWidth: 0,
                annotations: <CartesianChartAnnotation>[
                  CartesianChartAnnotation(
                    widget: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Text(
                        barData[activeBarIndex].value.toString(),
                        style:
                            const TextStyle(fontSize: 10, color: Colors.black),
                      ),
                    ),
                    coordinateUnit: CoordinateUnit.point,
                    x: barData[activeBarIndex].day,
                    y: barData[activeBarIndex].value + 2,
                  ),
                ],
                primaryXAxis: CategoryAxis(
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                ),
                primaryYAxis: NumericAxis(
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                ),
                series: <CartesianSeries>[
                  ColumnSeries<ChartData, String>(
                    dataSource: barData,
                    xValueMapper: (ChartData data, _) => data.day,
                    yValueMapper: (ChartData data, _) => data.value,
                    width: 0.6,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    pointColorMapper: (ChartData data, int index) {
                      if (index == activeBarIndex) {
                        return Colors.transparent;
                      }
                      return Colors.grey.shade400;
                    },
                  ),
                  ColumnSeries<ChartData, String>(
                    dataSource: [barData[activeBarIndex]],
                    xValueMapper: (ChartData data, _) => data.day,
                    yValueMapper: (ChartData data, _) => data.value,
                    width: 0.6,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    gradient: const LinearGradient(
                      colors: [mintGreen, lightGreen],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
