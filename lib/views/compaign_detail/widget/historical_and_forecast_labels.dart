import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/model/chart_data_model.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
import 'package:provider/provider.dart';


class HistoricalAndForecastLabels extends StatelessWidget {
  const HistoricalAndForecastLabels({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<CompaignDetailViewModel, ChartDataModel>(
      selector: (_, value) => value.chartData,
      builder: (context, chartData, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 500;

            final labelStyle = TextStyle(
              color: Colors.white54,
              fontSize: isCompact ? 9 : 11,
            );

            const arrowStyle = TextStyle(
              color: Colors.white54,
              fontSize: 10,
            );

            return Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Row(
                children: [
                  Expanded(
                    flex: chartData.historicalFlex,
                    child: Row(
                      children: [
                        const Text(
                          "◄",
                          style: arrowStyle,
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white30,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          child: Text(
                            "Historical (${chartData.historicalDays} Days)",
                            maxLines: 1,
                            style: labelStyle,
                          ),
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white30,
                          ),
                        ),

                        const Text(
                          "►",
                          style: arrowStyle,
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    flex: chartData.forecastFlex,
                    child: Row(
                      children: [
                        const Text(
                          "◄",
                          style: arrowStyle,
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white30,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          child: Text(
                            "Forecast (${chartData.forecastDays} Days)",
                            maxLines: 1,
                            style: labelStyle,
                          ),
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white30,
                          ),
                        ),

                        const Text(
                          "►",
                          style: arrowStyle,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}