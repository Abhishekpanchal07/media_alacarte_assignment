import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/parameter_key_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_viewmodel.dart';
import 'package:media_alacarte_assignment/routes/route_constants.dart';
import 'package:media_alacarte_assignment/views/common_helper/common_state_widget.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/shimmer/campaign_card_shimmer.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_card.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_search_bar.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/filter_chip_row.dart';
import 'package:provider/provider.dart';

class CampaignsScreen extends StatefulWidget {
  const CampaignsScreen({super.key});

  @override
  State<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends State<CampaignsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            /// SEARCH BAR
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: CampaignSearchBar(),
            ),

            /// FILTERS
            const FilterChipRow(),

            const SizedBox(height: 18),

            /// BODY
            Expanded(
              child:
                  Selector<
                    CampaignViewmodel,
                    ({
                      bool isLoading,
                      String? errorMessage,
                      List<Campaign> campaigns,
                    })
                  >(
                    selector: (_, viewModel) => (
                      isLoading: viewModel.showProgressLoader,
                      errorMessage: viewModel.errorMessage,
                      campaigns: viewModel.filteredCampaigns,
                    ),
                    builder: (context, data, _) {
                      /// LOADING
                      if (data.isLoading) {
                        return ListView.separated(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 24,
                          ),
                          itemCount: 5,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 18),
                          itemBuilder: (_, _) => const CampaignCardShimmer(),
                        );
                      }

                      /// ERROR
                      if (data.errorMessage != null) {
                        return CommonStateWidget(
                          stateType: CommonStateType.error,
                          title: "Failed to load campaigns",
                          subtitle: data.errorMessage,
                          onRetry: () {
                            context
                                .read<CampaignViewmodel>()
                                .fetchCampaignList();
                          },
                        );
                      }

                      /// EMPTY
                      if (data.campaigns.isEmpty) {
                        return const CommonStateWidget(
                          stateType: CommonStateType.empty,
                          title: "No campaigns found",
                          subtitle:
                              "There are currently no campaigns available.",
                        );
                      }

                      /// LIST
                      return
                      /// LIST
                      RefreshIndicator(
                        color: ColorConstants.primarycolor,
                        backgroundColor: ColorConstants.searchBackgroundColor,
                        onRefresh: () async {
                          await context
                              .read<CampaignViewmodel>()
                              .fetchCampaignList();
                        },
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 24,
                          ),
                          itemCount: data.campaigns.length,
                          itemBuilder: (context, index) {
                            final campaign = data.campaigns[index];

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: GestureDetector(
                                onTap: () => context.pushNamed(
                                  RouteConstants.campaignDetails,
                                  extra: {
                                    ParameterKeyConstants.campaignDetail:
                                        campaign,
                                  },
                                ),
                                child: CampaignCard(campaign: campaign),
                              ),
                            );
                          },
                        ),
                      );
                      /* return ListView.builder(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 24,
                        ),
                        itemCount: data.campaigns.length,
                        itemBuilder: (context, index) {
                          final campaign = data.campaigns[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 18),
                            child: GestureDetector(
                              onTap: () => context.pushNamed(
                                RouteConstants.campaignDetails,
                                extra: {
                                  ParameterKeyConstants.campaignDetail:
                                      campaign,
                                },
                              ),
                              child: CampaignCard(campaign: campaign),
                            ),
                          );
                        },
                      ); */
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
