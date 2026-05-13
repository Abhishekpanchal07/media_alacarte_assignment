import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/forecast_history_model.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/ctr_predicted_richtext.dart';
import 'package:media_alacarte_assignment/views/compaign_detail/widget/view_details_button.dart';

class BudgetRecommendationCard extends StatelessWidget {
  final Recommendation? recommendation;

  const BudgetRecommendationCard({super.key, required this.recommendation});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    final isIncrease = recommendation?.trend?.toLowerCase() != "downward";

    final trendText = recommendation?.trend?.toLowerCase() ?? "";

    final changePercent =
        recommendation?.changePercent?.toStringAsFixed(1) ?? "0";

    final message = recommendation?.message ?? "";
    final backgroundColor = isIncrease
        ? ColorConstants.activeStatusBackgroundColor
        : ColorConstants.crimsonRed.withValues(alpha: 0.08);

    final buttonColor = isIncrease
        ? ColorConstants.budgetButtonBackgroundColor
        : ColorConstants.crimsonRed.withValues(alpha: 0.08);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.budgetCardBackgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ColorConstants.budgetCardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ICON
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Icon(
                    isIncrease
                        ? Icons.trending_up_rounded
                        : Icons.trending_down_rounded,
                    color: isIncrease
                        ? ColorConstants.activeStatusColor
                        : ColorConstants.crimsonRed,
                    size: 30,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              /// TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ResponsiveText(
                      StringConstants.budgetRecommendation,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: isIncrease
                            ? ColorConstants.activeStatusColor
                            : ColorConstants.crimsonRed,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 2),

                    CtrPredictedRichtext(
                      isIncrease: isIncrease,
                      trendText: trendText,
                      changePercent: changePercent,
                    ),

                    const SizedBox(height: 8),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: ResponsiveText(
                            message,
                            maxLines: 10,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              color: ColorConstants.budgetDescriptionTextColor,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        const SizedBox(width: 18),

                        /// BUTTON
                        ViewDetailsButton(
                          buttonColor: buttonColor,
                          isIncrease: isIncrease,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
