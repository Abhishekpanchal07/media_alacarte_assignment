import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CtrPerformanceText extends StatelessWidget {
  const CtrPerformanceText({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Flexible(
      child: ResponsiveText(
        "CTR Performance & Forecast",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.displaySmall?.copyWith(
          color: ColorConstants.whiteColor,
          fontSize: 14
        )
        ,
      ),
    );
  }
}
