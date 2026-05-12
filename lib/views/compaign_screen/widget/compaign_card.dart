import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/views/common_helper/image_view.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_metric_card.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_name.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_objective.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_status.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/current_and_total_value.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/progress_bar.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/start_date.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/total_spend_text.dart';

class CampaignCard extends StatelessWidget {
  final Campaign campaign;

  const CampaignCard({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final double progress = ((campaign.budgetUtilization ?? 0) / 100).clamp(
      0.0,
      1.0,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.backgroundDarkColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP SECTION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ICON
              ImageView(
                path: campaign.thumbnail ?? "",
                height: 56,
                width: 56,
                radius: 5,
              ),

              const SizedBox(width: 14),

              /// TITLE
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CompaignName(compaignName: campaign.name ?? ""),

                    const SizedBox(height: 6),

                    CompaignObjective(objective: campaign.objective ?? ""),
                  ],
                ),
              ),

              /// STATUS
              CompaignStatus(status: campaign.status ?? ""),
            ],
          ),

          const SizedBox(height: 28),

          /// SPEND
          TotalSpendText(),

          const SizedBox(height: 10),

          CurrentAndTotalValue(campaign: campaign),

          const SizedBox(height: 20),

          /// PROGRESS
          ProgressBar(
            progress: progress,
            budgetUtilization: campaign.budgetUtilization?.toInt(),
          ),

          const SizedBox(height: 28),

          /// STATS
          Row(
            children: [
              Expanded(
                child: CompaignMetricCard(
                  icon: Icons.remove_red_eye_outlined,
                  value: _formatCompact(campaign.impressions),
                  title: "Impressions",
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CompaignMetricCard(
                  icon: Icons.ads_click_outlined,
                  value: _formatCompact(campaign.clicks),
                  title: "Clicks",
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CompaignMetricCard(
                  icon: Icons.trending_up_rounded,
                  value: "${campaign.ctr ?? 0}%",
                  title: "CTR",
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// BOTTOM
          Row(
            children: [
              Expanded(
                child: StartDate(
                  value: campaign.startDate != null
                      ? DateFormat("dd MMM yyyy").format(campaign.startDate!)
                      : null,
                  title: StringConstants.startDate,
                ),
              ),

              Expanded(
                child: StartDate(
                  icon: Icons.gps_fixed_rounded,
                  title: StringConstants.audience,
                  value:
                      campaign.targetAudience?.regions?.join(", ") ??
                      StringConstants.allUsers,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatCompact(num? number) {
    return NumberFormat.compact().format(number ?? 0);
  }
}
