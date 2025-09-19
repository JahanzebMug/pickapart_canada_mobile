import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';

import '../../../domain/entities/shared/vendor_all_parts_entity.dart';

class ChartData {
  final String category;
  final int count;
  final double percentage;
  ChartData(this.category, this.count, this.percentage);
}

class TotalListedCategoryMobile extends StatelessWidget {
  final List<PartEntity> parts;

  const TotalListedCategoryMobile({super.key, required this.parts});

  List<ChartData> _generateChartData(List<PartEntity> parts) {
    int original = 0;
    int afterMarket = 0;
    int usedScrap = 0;

    for (var part in parts) {
      final cls = part.inventory.inveClass.trim().toLowerCase();

      debugPrint("Inventory Class: $cls"); // 👀 Logs incoming data

      if (cls.contains('original') || cls.contains('manufacturer')) {
        original++;
      } else if (cls.contains('after market')) {
        afterMarket++;
      } else if (cls.contains('used') || cls.contains('scrap')) {
        usedScrap++;
      }
    }

    final total = original + afterMarket + usedScrap;

    if (total == 0) return [];

    return [
      ChartData("Original", original, (original / total) * 100),
      ChartData("After Market", afterMarket, (afterMarket / total) * 100),
      ChartData("Used Scrap", usedScrap, (usedScrap / total) * 100),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = _generateChartData(parts);
    final totalItems = chartData.fold<int>(0, (sum, item) => sum + item.count);

    return Container(
      decoration: customContainerDecoration(
        color: lightGrey,
        borderRadius: 6,
        borderColor: lightGrey,
      ),
      child: Padding(
        padding: AppSpacing.paddingH10V10,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Total Listed By Category - $totalItems",
              style: AppTextStyle.bodyLargeBlack500,
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 180,
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: SfCircularChart(
                      annotations: [
                        CircularChartAnnotation(
                          widget: const Text(
                            "Listed\nCategories",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 9,
                              color: Colors.black,
                            ),
                          ),
                          angle: 0,
                          radius: '0%',
                        ),
                      ],
                      series: <CircularSeries>[
                        DoughnutSeries<ChartData, String>(
                          dataSource: chartData,
                          xValueMapper: (ChartData data, _) => data.category,
                          yValueMapper: (ChartData data, _) => data.count,
                          innerRadius: '45%',
                          startAngle: -90,
                          endAngle: 270,
                          pointColorMapper: (ChartData data, _) {
                            switch (data.category) {
                              case "Original":
                                return Colors.black;
                              case "After Market":
                                return Colors.blue;
                              case "Used Scrap":
                                return Colors.green;
                              default:
                                return Colors.grey;
                            }
                          },
                          dataLabelSettings: const DataLabelSettings(
                            isVisible: true,
                            labelPosition: ChartDataLabelPosition.outside,
                            textStyle: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  /// Legend
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 8,
                    children: chartData.map((data) {
                      Color legendColor;
                      switch (data.category) {
                        case "Original":
                          legendColor = Colors.black;
                          break;
                        case "After Market":
                          legendColor = Colors.blue;
                          break;
                        case "Used Scrap":
                          legendColor = Colors.green;
                          break;
                        default:
                          legendColor = Colors.grey;
                      }
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: legendColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${data.category} - ${data.count} (${data.percentage.toStringAsFixed(1)}%)',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 9,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
