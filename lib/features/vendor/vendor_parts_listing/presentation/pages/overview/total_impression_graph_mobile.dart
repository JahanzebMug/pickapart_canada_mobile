import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:picksapart/core/constant/app_spacing.dart';

import '../../../domain/entities/shared/vendor_all_parts_entity.dart';

/// Data model for the chart.
class ChartData {
  final String month;
  final double value;
  ChartData(this.month, this.value);
}

class SyncfusionChartMobileWidget extends StatefulWidget {
  final List<ImpressionEntity> impressions;
  final EdgeInsets margin;

  const SyncfusionChartMobileWidget({
    Key? key,
    required this.impressions,
    this.margin = AppSpacing.paddingH20V20,
  }) : super(key: key);

  @override
  State<SyncfusionChartMobileWidget> createState() =>
      _SyncfusionChartMobileWidgetState();
}

class _SyncfusionChartMobileWidgetState
    extends State<SyncfusionChartMobileWidget> {
  String selectedValue = 'Per Month';
  late List<ChartData> solidLineData;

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
  void initState() {
    super.initState();
    solidLineData = _generateMonthlyImpressionData(widget.impressions);
  }

  @override
  void didUpdateWidget(covariant SyncfusionChartMobileWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.impressions != widget.impressions) {
      setState(() {
        solidLineData = _generateMonthlyImpressionData(widget.impressions);
      });
    }
  }

  List<ChartData> _generateMonthlyImpressionData(
      List<ImpressionEntity> impressions) {
    final Map<int, int> monthCounts = {
      for (int i = 1; i <= 12; i++) i: 0,
    };

    // ✅ Filter impressions by "Request Part"
    final filtered = impressions.where((e) => e.type == "Request Part");

    for (final impression in filtered) {
      try {
        final date = DateTime.parse(impression.createdAt);
        monthCounts[date.month] = monthCounts[date.month]! + 1;
      } catch (_) {
        debugPrint("Error parsing: ${impression.createdAt}");
      }
    }

    final List<String> monthLabels = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return List.generate(12, (index) {
      final month = index + 1;
      final label = monthLabels[index];
      final count = monthCounts[month]!.toDouble();
      return ChartData(label, count);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double maxY =
        solidLineData.map((e) => e.value).fold(0, (a, b) => a > b ? a : b);
    final double yAxisMax = (maxY <= 5) ? 5 : (maxY + 5).ceilToDouble();
    final double interval = (yAxisMax / 6).ceilToDouble();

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
                  "Total Impressions",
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

          /// Horizontal Scrollable Chart
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 900,
              child: SfCartesianChart(
                plotAreaBorderWidth: 0,
                primaryXAxis: CategoryAxis(
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(
                    width: 1,
                    color: Colors.grey,
                  ),
                  majorTickLines: const MajorTickLines(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                ),
                primaryYAxis: NumericAxis(
                  labelFormat: '{value}',
                  minimum: 0,
                  maximum: yAxisMax,
                  interval: interval,
                  labelStyle: const TextStyle(fontSize: 12),
                  axisLine: const AxisLine(
                    width: 1,
                    color: Colors.grey,
                  ),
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
