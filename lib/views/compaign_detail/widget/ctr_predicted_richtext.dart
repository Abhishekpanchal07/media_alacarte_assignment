import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';

class CtrPredictedRichtext extends StatelessWidget {
  final bool isIncrease;
  final String trendText;
  final String changePercent;
  const CtrPredictedRichtext({
    super.key,
    required this.isIncrease,
    required this.trendText,
    required this.changePercent,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text:
                '${StringConstants.ctrPredictedTo} $trendText by $changePercent%',
            style: textTheme.bodySmall?.copyWith(
              color: ColorConstants.whiteColor,
              fontSize: 14,
            ),
          ),

          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Icon(
                isIncrease
                    ? Icons.north_east_rounded
                    : Icons.south_east_rounded,
                color: isIncrease
                    ? ColorConstants.activeStatusColor
                    : ColorConstants.crimsonRed,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
