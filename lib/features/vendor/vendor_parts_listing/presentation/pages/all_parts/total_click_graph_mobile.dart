import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:picksapart/core/constant/app_spacing.dart';

import '../../../domain/entities/shared/vendor_all_parts_entity.dart';

class ChartData {
  final String day;
  final double value;
  ChartData(this.day, this.value);
}

class TotalClicksGraphMobile extends StatefulWidget {
  final List<ImpressionEntity> impressions;

  const TotalClicksGraphMobile({super.key, required this.impressions});

  @override
  State<TotalClicksGraphMobile> createState() => _TotalClicksGraphMobileState();
}

class _TotalClicksGraphMobileState extends State<TotalClicksGraphMobile> {
  String selectedValue = 'Per Week';
  List<ChartData> barData = [];
  int activeBarIndex = 0;

  @override
  void initState() {
    super.initState();
    _generateDayWiseClickData();
  }

  @override
  void didUpdateWidget(covariant TotalClicksGraphMobile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.impressions != widget.impressions) {
      _generateDayWiseClickData();
    }
  }

  void _generateDayWiseClickData() {
    final Map<String, int> dayCounts = {
      'Mon': 0,
      'Tue': 0,
      'Wed': 0,
      'Thu': 0,
      'Fri': 0,
      'Sat': 0,
      'Sun': 0,
    };

    final filtered = widget.impressions.where((e) =>
        e.type.toLowerCase().trim() == "part click" &&
        e.createdAt.trim().isNotEmpty);

    for (final impression in filtered) {
      try {
        final date = DateTime.parse(impression.createdAt);
        final weekday = date.weekday;
        final label = _getWeekdayLabel(weekday);
        if (label.isNotEmpty) {
          dayCounts[label] = dayCounts[label]! + 1;
        }
      } catch (e) {
        debugPrint("Invalid createdAt: ${impression.createdAt}");
      }
    }

    debugPrint("📊 Total Part Clicks Per Day:");
    dayCounts.forEach((k, v) => debugPrint("$k => $v"));

    barData = dayCounts.entries
        .map((entry) => ChartData(entry.key, entry.value.toDouble()))
        .toList();

    activeBarIndex = _getMaxValueIndex(barData);
    setState(() {});
  }

  String _getWeekdayLabel(int weekday) {
    switch (weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }

  int _getMaxValueIndex(List<ChartData> data) {
    double max = -1;
    int index = 0;
    for (int i = 0; i < data.length; i++) {
      if (data[i].value > max) {
        max = data[i].value;
        index = i;
      }
    }
    return index;
  }

  @override
  Widget build(BuildContext context) {
    final maxY =
        (barData.map((e) => e.value).fold(0.0, (a, b) => a > b ? a : b)) + 10;

    return Container(
      height: 230,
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
                Text("Total Clicks", style: AppTextStyle.bodyLargeBlack500),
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
                          .map((value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value,
                                    style: AppTextStyle.bodyLargeBlack500),
                              ))
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              annotations: <CartesianChartAnnotation>[
                if (barData.isNotEmpty)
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
                        barData[activeBarIndex].value.toInt().toString(),
                        style:
                            const TextStyle(fontSize: 10, color: Colors.black),
                      ),
                    ),
                    coordinateUnit: CoordinateUnit.point,
                    x: barData[activeBarIndex].day,
                    y: barData[activeBarIndex].value + 5,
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
                minimum: 0,
                maximum: maxY,
                interval: (maxY / 3).ceilToDouble(),
              ),
              series: <CartesianSeries>[
                ColumnSeries<ChartData, String>(
                  dataSource: barData,
                  xValueMapper: (ChartData data, _) => data.day,
                  yValueMapper: (ChartData data, _) => data.value,
                  width: 0.6,
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                  pointColorMapper: (ChartData data, int index) {
                    return data.value == 0
                        ? Colors.grey.shade400
                        : (index == activeBarIndex ? mintGreen : lightGreen);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
