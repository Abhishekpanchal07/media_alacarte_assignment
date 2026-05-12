import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CompaignMetricCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String title;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const CompaignMetricCard({
    super.key,
    required this.icon,
    required this.value,
    required this.title, this.color, this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color ?? Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        children: [
          Icon(icon, color: ColorConstants.cyanBlue, size: 20),
          const SizedBox(height: 10),
          ResponsiveText(
            value,
            style: textTheme.bodySmall?.copyWith(
              color: ColorConstants.whiteColor,
            ),
          ),
          const SizedBox(height: 8),
          ResponsiveText(
            title,
            style: textTheme.bodySmall?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
