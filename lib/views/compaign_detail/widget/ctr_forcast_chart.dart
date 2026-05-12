import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/ctr_performance_text.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/date_range_dropdown.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/info_icon.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/legend.dart';

class CtrForecastChart extends StatelessWidget {
  final CampaignHistoryModel historyModel;
  final ForecastHistoryModel forecastModel;

  const CtrForecastChart({
    super.key,
    required this.historyModel,
    required this.forecastModel,
  });

  @override
  Widget build(BuildContext context) {
    final history = historyModel.history ?? [];
    final forecast = forecastModel.forecast ?? [];

    final List<FlSpot> historicalSpots = [];
    final List<FlSpot> forecastSpots = [];
    final List<FlSpot> upperBoundSpots = [];
    final List<FlSpot> lowerBoundSpots = [];

    int index = 0;

    /// HISTORICAL DATA
    for (final item in history) {
      historicalSpots.add(FlSpot(index.toDouble(), (item.ctr ?? 0) * 100));
      index++;
    }

    final forecastStartIndex = index - 1;

    /// FORECAST DATA
    for (int i = 0; i < forecast.length; i++) {
      final item = forecast[i];

      forecastSpots.add(
        FlSpot(
          (forecastStartIndex + i).toDouble(),
          (item.predictedCtr ?? 0) * 100,
        ),
      );

      upperBoundSpots.add(
        FlSpot(
          (forecastStartIndex + i).toDouble(),
          (item.upperBound ?? 0) * 100,
        ),
      );

      lowerBoundSpots.add(
        FlSpot(
          (forecastStartIndex + i).toDouble(),
          (item.lowerBound ?? 0) * 100,
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF111118),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    CtrPerformanceText(),

                    const SizedBox(width: 8),

                    const InfoIcon(),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              DateRangeDropdown(),
            ],
          ),

          const SizedBox(height: 24),

          /// LEGENDS
          Wrap(
            spacing: 28,
            runSpacing: 12,
            children: [
              Legend(
                title: "Historical CTR",
                color: const Color(0xFF00D1FF),
                isDashed: false,
              ),

              Legend(
                title: "Forecast CTR",
                color: const Color(0xFF00D1FF),
                isDashed: true,
              ),
            ],
          ),

          const SizedBox(height: 24),

           ResponsiveText(
            "CTR (%)",
            style: context.textTheme.bodyMedium?.copyWith(
              
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 350,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: 6.2,

                gridData: const FlGridData(show: false),

                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    left: BorderSide(color: Colors.white.withOpacity(0.2)),
                    bottom: BorderSide(color: Colors.white.withOpacity(0.2)),
                  ),
                ),

                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),

                  /// LEFT TITLES
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: 2,
                      getTitlesWidget: (value, meta) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ResponsiveText(
                            "${value.toInt()}%",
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
                      getTitlesWidget: (value, meta) {
                        final int index = value.toInt();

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
                          child: Text(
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
                      x: forecastStartIndex.toDouble(),
                      color: Colors.white30,
                      strokeWidth: 1,
                      dashArray: [8, 6],
                    ),
                  ],
                ),

                lineBarsData: [
                  /// HISTORICAL LINE
                  LineChartBarData(
                    spots: historicalSpots,
                    isCurved: true,
                    color: const Color(0xFF00D1FF),
                    barWidth: 2,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF00D1FF).withOpacity(0.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  /// FORECAST UPPER AREA
                  LineChartBarData(
                    spots: upperBoundSpots,
                    isCurved: true,
                    color: Colors.transparent,
                    barWidth: 0,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      cutOffY: 0,
                      applyCutOffY: false,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF00D1FF).withOpacity(0.15),
                          const Color(0xFF00D1FF).withOpacity(0.02),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  /// FORECAST LOWER
                  LineChartBarData(
                    spots: lowerBoundSpots,
                    isCurved: true,
                    color: Colors.transparent,
                    barWidth: 0,
                    dotData: const FlDotData(show: false),
                  ),

                  /// FORECAST LINE
                  LineChartBarData(
                    spots: forecastSpots,
                    isCurved: true,
                    color: const Color(0xFF00D1FF),
                    barWidth: 2,
                    dashArray: [6, 6],
                    dotData: const FlDotData(show: false),
                  ),
                ],

                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => const Color(0xFF1B1B25),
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
          ),
        ],
      ),
    );
  }

  
}

