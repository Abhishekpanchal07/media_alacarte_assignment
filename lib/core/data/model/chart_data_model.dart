import 'package:fl_chart/fl_chart.dart';

class ChartDataModel {
  final List<FlSpot> historicalSpots;
  final List<FlSpot> forecastSpots;
  final List<FlSpot> upperBoundSpots;
  final List<FlSpot> lowerBoundSpots;
  final double chartMaxY;
  final double yInterval;
  final int forecastStartIndex;
  final int historicalDays;
  final int forecastDays;
  final int historicalFlex;
  final int forecastFlex;

  const ChartDataModel({
    required this.historicalSpots,
    required this.forecastSpots,
    required this.upperBoundSpots,
    required this.lowerBoundSpots,
    required this.chartMaxY,
    required this.yInterval,
    required this.forecastStartIndex,
    required this.historicalDays,
    required this.forecastDays,
    required this.historicalFlex,
    required this.forecastFlex,
  });
}
