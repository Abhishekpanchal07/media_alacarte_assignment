import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/data_source/repository/compaign_api_service.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';

class CompaignDetailViewModel extends ChangeNotifier {
  bool _showProgressLoader = false;
  bool get showProgressLoader => _showProgressLoader;
  ForecastHistoryModel? forecastModel;
  CampaignHistoryModel? campaignHistoryModel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final _campaignApiService = CompaignApiService();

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
}
