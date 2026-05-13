import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class ViewDetailsButton extends StatelessWidget {
  final Color buttonColor;
  final bool isIncrease;
  const ViewDetailsButton({
    super.key,
    required this.buttonColor,
    required this.isIncrease,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: isIncrease
              ? ColorConstants.activeStatusColor
              : ColorConstants.crimsonRed,
        ),
      ),
      child: ResponsiveText(
        StringConstants.viewDetails,
        style: textTheme.bodyMedium?.copyWith(
          color: isIncrease
              ? ColorConstants.activeStatusColor
              : ColorConstants.crimsonRed,
          fontSize: 12,
        ),
      ),
    );
  }
}
