import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/ctr_performance_text.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/date_range_dropdown.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/historical_and_forecast_labels.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/history_chart.dart';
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
      final predicted = (item.predictedCtr ?? 0) * 100;
      final upper = (item.upperBound ?? 0) * 100;
      final lower = (item.lowerBound ?? 0) * 100;

      forecastSpots.add(FlSpot((forecastStartIndex + i).toDouble(), predicted));

      // Narrow the confidence band to 40% of original distance
      upperBoundSpots.add(
        FlSpot(
          (forecastStartIndex + i).toDouble(),
          predicted + (upper - predicted) * 0.4,
        ),
      );

      lowerBoundSpots.add(
        FlSpot(
          (forecastStartIndex + i).toDouble(),
          predicted + (lower - predicted) * 0.4,
        ),
      );
    }

    // Calculate dynamic maxY from all data points
    double dataMax = 0;
    for (final spot in [
      ...historicalSpots,
      ...forecastSpots,
      ...upperBoundSpots,
    ]) {
      if (spot.y > dataMax) dataMax = spot.y;
    }
    // Choose interval to always show ~5 labels

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.chartCardBackgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ColorConstants.chartCardBorderColor),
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
                color: ColorConstants.chartLineColor,
                isDashed: false,
              ),

              Legend(
                title: "Forecast CTR",
                color: ColorConstants.chartLineColor,
                isDashed: true,
              ),
            ],
          ),

          const SizedBox(height: 24),

          ResponsiveText(
            "CTR (%)",
            style: context.textTheme.bodyMedium?.copyWith(fontSize: 14),
          ),

          const SizedBox(height: 20),

          /// HISTORICAL & FORECAST SECTION LABELS
          HistoricalAndForecastLabels(
           
          ),

          const SizedBox(height: 12),

          HistoryChart(),
           
        ],
      ),
    );
  }
}
