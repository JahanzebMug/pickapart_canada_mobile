import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Data model for the donut chart.
class ChartData {
  final String category;
  final double value;
  ChartData(this.category, this.value);
}

class TotalListedCategoryMobile extends StatelessWidget {
  const TotalListedCategoryMobile({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data: percentages for each category.
    final List<ChartData> chartData = [
      ChartData("Original", 40),
      ChartData("Used Scrap", 30),
      ChartData("After Market", 30),
    ];

    // Build legend items from chartData.
    List<Widget> legendItems = chartData.map((data) {
      Color legendColor;
      switch (data.category) {
        case "Original":
          legendColor = Colors.black;
          break;
        case "Used Scrap":
          legendColor = Colors.green;
          break;
        case "After Market":
          legendColor = Colors.blue;
          break;
        default:
          legendColor = Colors.grey;
      }
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: legendColor,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${data.category}  ${data.value.toString()}%',
              style:
                  AppTextStyle.montserratSemiBold12Black.copyWith(fontSize: 12),
            ),
          ],
        ),
      );
    }).toList();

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
              "Total Listed By Category - 1650 (100%)",
              style: AppTextStyle.bodyLargeBlack500,
            ),
            const SizedBox(height: 10),

            /// Scrollable Row for Donut Chart + Legend (mobile friendly)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(
                    height: 250,
                    width: 250, // Prevent squishing the chart
                    child: SfCircularChart(
                      annotations: <CircularChartAnnotation>[
                        CircularChartAnnotation(
                          widget: const Text(
                            "Listed\nCategories",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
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
                          yValueMapper: (ChartData data, _) => data.value,
                          dataLabelSettings: DataLabelSettings(
                            isVisible: true,
                            labelPosition: ChartDataLabelPosition.inside,
                            builder: (
                              dynamic data,
                              dynamic point,
                              dynamic series,
                              int pointIndex,
                              int seriesIndex,
                            ) {
                              Color borderColor;
                              switch (data.category) {
                                case "Original":
                                  borderColor = Colors.black;
                                  break;
                                case "Used Scrap":
                                  borderColor = Colors.green;
                                  break;
                                case "After Market":
                                  borderColor = Colors.blue;
                                  break;
                                default:
                                  borderColor = Colors.grey;
                              }
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    data.category,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 9,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: borderColor),
                                    ),
                                    child: Text(
                                      '${data.value.toString()}%',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          pointColorMapper: (ChartData data, _) {
                            switch (data.category) {
                              case "Original":
                                return Colors.black;
                              case "Used Scrap":
                                return Colors.green;
                              case "After Market":
                                return Colors.blue;
                              default:
                                return Colors.grey;
                            }
                          },
                          innerRadius: '40%',
                          startAngle: -90,
                          endAngle: 270,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: legendItems,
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
