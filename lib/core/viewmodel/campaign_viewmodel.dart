import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/data/data_source/repository/compaign_api_service.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';

class CampaignViewmodel extends ChangeNotifier {
  bool _showProgressLoader = false;
  bool get showProgressLoader => _showProgressLoader;
  CampaignsModel? campaignsModel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final _campaignApiService = CompaignApiService();

  /// FILTER
  String _selectedFilter = "All";
  String get selectedFilter => _selectedFilter;

  /// FILTERED LIST
  List<Campaign> get filteredCampaigns {
    final campaigns = campaignsModel?.campaigns ?? [];

    if (_selectedFilter == "All") {
      return campaigns;
    }

    return campaigns.where((campaign) {
      return campaign.status?.toLowerCase() ==
          _selectedFilter.toLowerCase();
    }).toList();
  }

  void changeFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _showProgressLoader = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> fetchCampaignList() async {
    _setLoading(true);
    _setError(null);

    try {
      final result = await _campaignApiService.fetchCampaignList();
      if (result != null) {
        campaignsModel = result;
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
