import 'package:flutter/material.dart';

import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CampaignSearchBar extends StatelessWidget {
  const CampaignSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: ColorConstants.backgroundDarkColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: ColorConstants.borderDarkColor, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          /// SEARCH ICON
          const Icon(
            Icons.search_rounded,
            color: ColorConstants.whiteColor,
            size: 24,
          ),

          const SizedBox(width: 12),

          /// HINT TEXT
          Expanded(
            child: ResponsiveText(
              StringConstants.searchCampaigns,

              style: textTheme.bodyMedium,
            ),
          ),

          /// FILTER ICON
          const Icon(
            Icons.tune_rounded,
            color: ColorConstants.whiteColor,
            size: 28,
          ),
        ],
      ),
    );
  }
}
