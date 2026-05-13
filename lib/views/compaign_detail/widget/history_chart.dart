import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/data/model/chart_data_model.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
import 'package:provider/provider.dart';

import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class HistoryChart extends StatelessWidget {
  const HistoryChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<CompaignDetailViewModel, ChartDataModel>(
      selector: (_, value) => value.chartData,
      builder: (context, chartData, child) {
        final viewModel = context.read<CompaignDetailViewModel>();

        final history = viewModel.campaignHistoryModel?.history ?? [];
        final forecast = viewModel.forecastModel?.forecast ?? [];

        return SizedBox(
          height: 350,
          child: LineChart(
            LineChartData(
              minY: 0,
              maxY: chartData.chartMaxY,

              betweenBarsData: [
                BetweenBarsData(
                  fromIndex: 1,
                  toIndex: 2,
                  color: ColorConstants.forecastConfidenceAreaColor,
                ),
              ],

              gridData: const FlGridData(show: false),

              borderData: FlBorderData(
                show: true,
                border: Border(
                  left: BorderSide(
                    color: ColorConstants.chartAxisBorderColor,
                  ),
                  bottom: BorderSide(
                    color: ColorConstants.chartAxisBorderColor,
                  ),
                ),
              ),

              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),

                /// LEFT TITLES
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 48,
                    interval: chartData.yInterval,
                    getTitlesWidget: (titleValue, meta) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ResponsiveText(
                          "${titleValue.toInt()}%",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                /// BOTTOM TITLES
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 7,
                    reservedSize: 40,
                    getTitlesWidget: (titleValue, meta) {
                      final int index = titleValue.toInt();

                      DateTime? date;

                      if (index < history.length) {
                        date = history[index].date;
                      } else {
                        final forecastIndex = index - history.length;

                        if (forecastIndex >= 0 &&
                            forecastIndex < forecast.length) {
                          date = forecast[forecastIndex].date;
                        }
                      }

                      if (date == null) {
                        return const SizedBox();
                      }

                      return Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: ResponsiveText(
                          DateFormat("dd MMM").format(date),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              /// VERTICAL DASHED LINE
              extraLinesData: ExtraLinesData(
                verticalLines: [
                  VerticalLine(
                    x: chartData.forecastStartIndex.toDouble(),
                    color: Colors.white30,
                    strokeWidth: 1,
                    dashArray: [8, 6],
                  ),
                ],
              ),

              lineBarsData: [
                /// HISTORICAL LINE
                LineChartBarData(
                  spots: chartData.historicalSpots,
                  isCurved: true,
                  color: ColorConstants.chartLineColor,
                  barWidth: 0.9,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        ColorConstants.historicalAreaColor,
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                /// FORECAST UPPER BOUND
                LineChartBarData(
                  spots: chartData.upperBoundSpots,
                  isCurved: true,
                  color: Colors.transparent,
                  barWidth: 0,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: false),
                ),

                /// FORECAST LOWER BOUND
                LineChartBarData(
                  spots: chartData.lowerBoundSpots,
                  isCurved: true,
                  color: Colors.transparent,
                  barWidth: 0,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: false),
                ),

                /// FORECAST LINE
                LineChartBarData(
                  spots: chartData.forecastSpots,
                  isCurved: true,
                  color: ColorConstants.cyanBlue,
                  barWidth: 0.9,
                  dashArray: [5, 5],
                  dotData: const FlDotData(show: false),
                ),
              ],

              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) =>
                      ColorConstants.chartTooltipColor,
                  getTooltipItems: (spots) {
                    return spots.map((spot) {
                      return LineTooltipItem(
                        "${spot.y.toStringAsFixed(2)}%",
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}