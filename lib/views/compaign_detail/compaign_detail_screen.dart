import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaign_history_model.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_detail_viewmodel.dart';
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
              SizedBox(height: 20,),
      
              Consumer<CompaignDetailViewModel>(
                builder: (context, value, child) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: CtrForecastChart(
                    forecastModel: value.forecastModel ?? ForecastHistoryModel(),
                    historyModel:
                        value.campaignHistoryModel ?? CampaignHistoryModel(),
                  ),
                ),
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
