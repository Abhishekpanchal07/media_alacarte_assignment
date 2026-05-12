import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';

class CurrentAndTotalValue extends StatelessWidget {
  final Campaign campaign;
  const CurrentAndTotalValue({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "${_formatNumber(campaign.spend)} ${campaign.currency}",
            style: textTheme.bodyMedium?.copyWith(
              color: ColorConstants.whiteColor,
            ),
          ),
          TextSpan(
            text: " / ${_formatNumber(campaign.budget)} ${campaign.currency}",
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  String _formatNumber(num? number) {
    return NumberFormat("#,##0").format(number ?? 0);
  }
}
