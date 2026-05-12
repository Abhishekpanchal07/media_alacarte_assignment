import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class StartDate extends StatelessWidget {
 
  final String? title;
   final String? value;
  final IconData? icon;

  const StartDate({super.key,  this.title, this.value, this.icon});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Row(
      children: [
        Icon(
          icon ?? Icons.calendar_month_rounded,
          color: ColorConstants.cyanBlue,
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ResponsiveText(
              title ?? "Start date",
              style: textTheme.bodySmall?.copyWith(fontSize: 12),
            ),

            ResponsiveText(
              value ?? "-",
              style: textTheme.bodySmall?.copyWith(
                color: ColorConstants.whiteColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
