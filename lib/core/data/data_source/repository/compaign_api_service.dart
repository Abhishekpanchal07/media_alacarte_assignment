import 'dart:convert';
import 'dart:developer';
import 'package:media_alacarte_assignment/core/data/data_source/api_endpoint_constants.dart';
import 'package:media_alacarte_assignment/core/data/data_source/api_service.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/enum/api_request_enum.dart';

class CompaignApiService {
  // Private constructor
  CompaignApiService._privateConstructor();

  // Singleton instance
  static final CompaignApiService _instance =
      CompaignApiService._privateConstructor();

  // Factory constructor to return the same instance
  factory CompaignApiService() => _instance;

  // ApiService instance
  final ApiService apiService = ApiService();

  Future<CampaignsModel?> fetchCampaignList() async {
    try {
      final response = await apiService.makeApiRequest(
        method: ApiRequestEmun.get.name,
        endpoint: ApiEndpointConstants.campaignsListEndpoint,
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = jsonDecode(response.data);

        final campaignsList = CampaignsModel.fromJson(
          Map<String, dynamic>.from(data),
        );
        log("CampaignsModel response: $campaignsList");
        return campaignsList;
      } else {
        log("Unexpected status code: ${response.statusCode}");
        return null;
      }
    } catch (e, stacktrace) {
      log("Error while fetching CampaignsModel: $e");
      log("Stacktrace: $stacktrace");
    }
    return null;
  }

  Future<CampaignHistoryModel?> fetchCampaign30DaysHistory({
    required String campaignId,
  }) async {
    try {
      final response = await apiService.makeApiRequest(
        method: ApiRequestEmun.get.name,
        endpoint:
            "${ApiEndpointConstants.campaignsDetailEndpoint}$campaignId/history",
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = jsonDecode(response.data);

        final campaignHistory = CampaignHistoryModel.fromJson(
          Map<String, dynamic>.from(data),
        );
        log("CampaignHistoryModel response: $campaignHistory");
        return campaignHistory;
      } else {
        log("Unexpected status code: ${response.statusCode}");
        return null;
      }
    } catch (e, stacktrace) {
      log("Error while fetching CampaignHistoryModel: $e");
      log("Stacktrace: $stacktrace");
    }
    return null;
  }

  Future<ForecastHistoryModel?> fetchCampaignForecast({required dynamic body}) async {
    try {
      final response = await apiService.makeApiRequest(
        method: ApiRequestEmun.post.name,
        endpoint: ApiEndpointConstants.fetchSevenDaysForecast,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = jsonDecode(response.data);

        final forecastHistory = ForecastHistoryModel.fromJson(
          Map<String, dynamic>.from(data),
        );
        log("ForecastHistoryModel response: $forecastHistory");
        return forecastHistory;
      } else {
        log("Unexpected status code: ${response.statusCode}");
        return null;
      }
    } catch (e, stacktrace) {
      log("Error while fetching ForecastHistoryModel: $e");
      log("Stacktrace: $stacktrace");
    }
    return null;
  }
}
