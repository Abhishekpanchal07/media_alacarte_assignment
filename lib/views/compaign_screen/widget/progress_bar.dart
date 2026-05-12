import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  final int? budgetUtilization;

  const ProgressBar({
    super.key,
    required this.progress,
    this.budgetUtilization,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: ColorConstants.mediumGrayColor,
              valueColor: const AlwaysStoppedAnimation(ColorConstants.cyanBlue),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          "${budgetUtilization ?? 0}%",
          style: textTheme.bodySmall?.copyWith(
            color: ColorConstants.whiteColor,
          ),
        ),
      ],
    );
  }
}
