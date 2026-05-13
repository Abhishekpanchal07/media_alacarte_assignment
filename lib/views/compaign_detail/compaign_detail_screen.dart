import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
import 'package:media_alacarte_assignment/views/common_helper/common_state_widget.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/shimmer/budget_recommentation_card_shimmer.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/shimmer/ctr_forecast_card_shimmer.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/budget_recommendation_card.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/ctr_forcast_chart.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/custom_app_bar.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_metric_card.dart';
import 'package:provider/provider.dart';

class CompaignDetailScreen extends StatefulWidget {
  final Campaign? compaign;
  const CompaignDetailScreen({super.key, this.compaign});

  @override
  State<CompaignDetailScreen> createState() => _CompaignDetailScreenState();
}

class _CompaignDetailScreenState extends State<CompaignDetailScreen> {
  late final CompaignDetailViewModel _viewModel;

  @override
  @override
  void initState() {
    super.initState();
    _viewModel = context.read<CompaignDetailViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.fetchCampaignList(campaignId: widget.compaign?.id ?? "");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(compaign: widget.compaign),

              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 55 / 50,

                  children: [
                    CompaignMetricCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      color: ColorConstants.backgroundDarkColor,
                      icon: Icons.remove_red_eye_outlined,
                      value: _formatCompact(widget.compaign?.impressions),
                      title: "Impressions",
                    ),

                    CompaignMetricCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      color: ColorConstants.backgroundDarkColor,
                      icon: Icons.ads_click_outlined,
                      value: _formatCompact(widget.compaign?.clicks),
                      title: "Clicks",
                    ),

                    CompaignMetricCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      color: ColorConstants.backgroundDarkColor,
                      icon: Icons.trending_up_rounded,
                      value: "${widget.compaign?.ctr ?? 0}%",
                      title: "CTR",
                    ),

                    CompaignMetricCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      color: ColorConstants.backgroundDarkColor,
                      icon: Icons.wallet_outlined,
                      value: "${widget.compaign?.spend ?? 0}",
                      title: StringConstants.totalSpend,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Selector<
                CompaignDetailViewModel,
                ({
                  bool isLoading,
                  String? errorMessage,
                  CampaignHistoryModel? historyModel,
                  ForecastHistoryModel? forecastModel,
                })
              >(
                selector: (_, vm) => (
                  isLoading: vm.showProgressLoader,
                  errorMessage: vm.errorMessage,
                  historyModel: vm.campaignHistoryModel,
                  forecastModel: vm.forecastModel,
                ),
                builder: (context, state, child) {
                  /// LOADING
                  if (state.isLoading) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        children: [
                          CtrForecastCardShimmer(),
                          SizedBox(height: 10),
                          BudgetRecommendationCardShimmer(),
                        ],
                      ),
                    );
                  }

                  /// ERROR
                  if (state.errorMessage != null) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: CommonStateWidget(
                        stateType: CommonStateType.error,
                        title: "Unable to load forecast",
                        subtitle: state.errorMessage!,
                        onRetry: () {
                          context
                              .read<CompaignDetailViewModel>()
                              .fetchCampaignList(campaignId: "camp_003");
                        },
                      ),
                    );
                  }

                  /// EMPTY STATE
                  final history = state.historyModel?.history ?? [];

                  final forecast = state.forecastModel?.forecast ?? [];

                  if (history.isEmpty || forecast.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: CommonStateWidget(
                        stateType: CommonStateType.empty,
                        title: "No forecast data",
                        subtitle: "Forecast information is not available.",
                      ),
                    );
                  }

                  /// SUCCESS
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        CtrForecastChart(
                          forecastModel:
                              state.forecastModel ?? ForecastHistoryModel(),
                          historyModel:
                              state.historyModel ?? CampaignHistoryModel(),
                        ),
                        const SizedBox(height: 12),
                        BudgetRecommendationCard(
                          recommendation: state.forecastModel?.recommendation,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCompact(num? number) {
    return NumberFormat.compact().format(number ?? 0);
  }
}
