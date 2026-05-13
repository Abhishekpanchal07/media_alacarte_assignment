import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/data_source/repository/compaign_api_service.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/chart_data_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';

class CompaignDetailViewModel extends ChangeNotifier {
  bool _showProgressLoader = false;
  bool get showProgressLoader => _showProgressLoader;

  ForecastHistoryModel? forecastModel;
  CampaignHistoryModel? campaignHistoryModel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final _campaignApiService = CompaignApiService();

  /// CHART DATA
  final List<FlSpot> _historicalSpots = [];
  final List<FlSpot> _forecastSpots = [];
  final List<FlSpot> _upperBoundSpots = [];
  final List<FlSpot> _lowerBoundSpots = [];

  double _chartMaxY = 10;
  double _yInterval = 2;
  int _forecastStartIndex = 0;

  /// ADD THESE VARIABLES IN VIEWMODEL

  int _historicalDays = 0;
  int _forecastDays = 0;
  int _historicalFlex = 1;
  int _forecastFlex = 1;

  /// UPDATE chartData GETTER

  ChartDataModel get chartData => ChartDataModel(
    historicalSpots: _historicalSpots,
    forecastSpots: _forecastSpots,
    upperBoundSpots: _upperBoundSpots,
    lowerBoundSpots: _lowerBoundSpots,
    chartMaxY: _chartMaxY,
    yInterval: _yInterval,
    forecastStartIndex: _forecastStartIndex,
    historicalDays: _historicalDays,
    forecastDays: _forecastDays,
    historicalFlex: _historicalFlex,
    forecastFlex: _forecastFlex,
  );

  void _setLoading(bool value) {
    _showProgressLoader = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> fetchCampaignList({required String campaignId}) async {
    _setLoading(true);
    _setError(null);

    try {
      final result = await _campaignApiService.fetchCampaign30DaysHistory(
        campaignId: campaignId,
      );

      if (result != null) {
        campaignHistoryModel = result;

        forecastModel = await _campaignApiService.fetchCampaignForecast(
          body: campaignHistoryModel,
        );

        _prepareChartData();
      }

      notifyListeners();
      return result != null;
    } catch (e) {
      _setError("An error occurred while fetching data.");
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _prepareChartData() {
    _historicalSpots.clear();
    _forecastSpots.clear();
    _upperBoundSpots.clear();
    _lowerBoundSpots.clear();

    final history = campaignHistoryModel?.history ?? [];
    final forecast = forecastModel?.forecast ?? [];

    int index = 0;

    /// HISTORICAL DATA
    for (final item in history) {
      _historicalSpots.add(FlSpot(index.toDouble(), (item.ctr ?? 0) * 100));
      index++;
    }

    _forecastStartIndex = index - 1;

    /// FORECAST DATA
    for (int i = 0; i < forecast.length; i++) {
      final item = forecast[i];

      final predicted = (item.predictedCtr ?? 0) * 100;
      final upper = (item.upperBound ?? 0) * 100;
      final lower = (item.lowerBound ?? 0) * 100;

      final xValue = (_forecastStartIndex + i).toDouble();

      _forecastSpots.add(FlSpot(xValue, predicted));

      _upperBoundSpots.add(
        FlSpot(xValue, predicted + (upper - predicted) * 0.4),
      );

      _lowerBoundSpots.add(
        FlSpot(xValue, predicted + (lower - predicted) * 0.4),
      );
    }

    /// LABEL DATA
    _prepareLabelData();

    /// AXIS DATA
    _calculateChartAxis();
  }

  void _calculateChartAxis() {
    double dataMax = 0;

    for (final spot in [
      ..._historicalSpots,
      ..._forecastSpots,
      ..._upperBoundSpots,
    ]) {
      if (spot.y > dataMax) {
        dataMax = spot.y;
      }
    }

    if (dataMax <= 10) {
      _yInterval = 2;
    } else if (dataMax <= 25) {
      _yInterval = 5;
    } else if (dataMax <= 50) {
      _yInterval = 10;
    } else {
      _yInterval = 25;
    }

    _chartMaxY = ((dataMax / _yInterval).ceil() * _yInterval).toDouble().clamp(
      _yInterval * 2,
      double.infinity,
    );
  }

  /// ADD THIS METHOD IN VIEWMODEL

  void _prepareLabelData() {
    final history = campaignHistoryModel?.history ?? [];
    final forecast = forecastModel?.forecast ?? [];

    _historicalDays =
        (history.length >= 2 &&
            history.first.date != null &&
            history.last.date != null)
        ? history.last.date!.difference(history.first.date!).inDays.abs() + 1
        : history.length;

    _forecastDays =
        (forecast.length >= 2 &&
            forecast.first.date != null &&
            forecast.last.date != null)
        ? forecast.last.date!.difference(forecast.first.date!).inDays.abs() + 1
        : forecast.length;

    _historicalFlex = _forecastStartIndex > 0 ? _forecastStartIndex : 1;

    _forecastFlex = forecast.length > 1 ? forecast.length - 1 : 1;
  }
}
