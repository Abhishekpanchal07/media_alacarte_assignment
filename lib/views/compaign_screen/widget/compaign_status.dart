import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CompaignStatus extends StatelessWidget {
  final String status;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  const CompaignStatus({
    super.key,
    required this.status,
    this.padding, this.borderRadius,
  });

  Color _getTextColor() {
    switch (status.toLowerCase()) {
      case "active":
        return ColorConstants.activeStatusColor;

      case "paused":
        return ColorConstants.pausedStatusColor;

      case "ended":
        return ColorConstants.endedStatusColor;

      default:
        return ColorConstants.whiteColor;
    }
  }

  Color _getBackgroundColor() {
    switch (status.toLowerCase()) {
      case "active":
        return ColorConstants.activeStatusBackgroundColor;

      case "paused":
        return ColorConstants.pausedStatusBackgroundColor;

      case "ended":
        return ColorConstants.endedStatusBackgroundColor;

      default:
        return ColorConstants.backgroundDarkColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme.bodyMedium?.copyWith(
      color: _getTextColor(),
      fontSize: 14
     
    );
    final Color statusColor = _getTextColor();

    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          ResponsiveText(
            status,
            style: textTheme,
          ),
        ],
      ),
    );
  }
}