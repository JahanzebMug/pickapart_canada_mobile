import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Data model for the chart.
class ChartData {
  final String month;
  final double value;
  ChartData(this.month, this.value);
}

class SyncfusionChartMobileWidget extends StatefulWidget {
  final EdgeInsets margin;
  const SyncfusionChartMobileWidget({
    Key? key,
    this.margin = AppSpacing.paddingH20V20,
  }) : super(key: key);

  @override
  State<SyncfusionChartMobileWidget> createState() =>
      _SyncfusionChartMobileWidgetState();
}

class _SyncfusionChartMobileWidgetState
    extends State<SyncfusionChartMobileWidget> {
  String selectedValue = 'Per Month';

  final List<ChartData> solidLineData = [
    ChartData('Jan', 10),
    ChartData('Feb', 20),
    ChartData('Mar', 15),
    ChartData('Apr', 30),
    ChartData('May', 25),
    ChartData('Jun', 35),
    ChartData('Jul', 30),
    ChartData('Aug', 40),
    ChartData('Sep', 38),
    ChartData('Oct', 45),
    ChartData('Nov', 50),
    ChartData('Dec', 48),
  ];

  final List<ChartData> dottedLineData = [
    ChartData('Jan', 60),
    ChartData('Feb', 18),
    ChartData('Mar', 12),
    ChartData('Apr', 28),
    ChartData('May', 40),
    ChartData('Jun', 32),
    ChartData('Jul', 27),
    ChartData('Aug', 70),
    ChartData('Sep', 35),
    ChartData('Oct', 42),
    ChartData('Nov', 46),
    ChartData('Dec', 44),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin,
      decoration: customContainerDecoration(
        borderRadius: 6,
        borderColor: lightGrey,
        color: lightGrey,
      ),
      child: Column(
        children: [
          Padding(
            padding: AppSpacing.paddingH20V10,
            child: Row(
              children: [
                Text(
                  "Total Request",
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
                      items: <String>['Per Month', 'Per Year']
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

          /// Horizontal Scrollable Chart for Mobile
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: 180,
              width: 900, // Can be dynamically calculated based on data
              child: SfCartesianChart(
                plotAreaBorderWidth: 0,
                primaryXAxis: CategoryAxis(
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),

                  labelPlacement: LabelPlacement
                      .onTicks, // Aligns label directly on the tick
                  edgeLabelPlacement: EdgeLabelPlacement
                      .none, // Prevents shifting labels inward
                ),
                primaryYAxis: NumericAxis(
                  labelFormat: '{value}K',
                  minimum: 0,
                  maximum: 60,
                  interval: 20,
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <CartesianSeries<ChartData, String>>[
                  SplineAreaSeries<ChartData, String>(
                    dataSource: solidLineData,
                    xValueMapper: (ChartData data, _) => data.month,
                    yValueMapper: (ChartData data, _) => data.value,
                    borderColor: primaryColor,
                    borderWidth: 1,
                    gradient: LinearGradient(
                      colors: [
                        Colors.grey.withOpacity(0.1),
                        Colors.grey.withOpacity(0.1),
                      ],
                    ),
                  ),
                  SplineSeries<ChartData, String>(
                    dataSource: dottedLineData,
                    xValueMapper: (ChartData data, _) => data.month,
                    yValueMapper: (ChartData data, _) => data.value,
                    color: mintGreen,
                    width: 1,
                    dashArray: const <double>[6, 4],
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
