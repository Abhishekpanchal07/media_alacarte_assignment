import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CompaignObjective extends StatelessWidget {
  final String objective;
  const CompaignObjective({super.key, required this.objective});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ColorConstants.deepTealBlue,
        borderRadius: BorderRadius.circular(6),
      ),
      child: ResponsiveText(
        objective,
        style: textTheme.bodyMedium?.copyWith(
          color: ColorConstants.cyanBlue,
          fontSize: 14,
        ),
      ),
    );
  }
}
