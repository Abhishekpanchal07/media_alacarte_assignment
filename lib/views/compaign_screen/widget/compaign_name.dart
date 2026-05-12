import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class CompaignName extends StatelessWidget {
  final String compaignName;
  final double? width;
  const CompaignName({super.key, required this.compaignName, this.width});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return SizedBox(
      width: width ?? 120,
      child: ResponsiveText(
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        compaignName,
        style: textTheme.displaySmall?.copyWith(
          color: ColorConstants.whiteColor,
          fontSize: 16,
        ),
      ),
    );
  }
}
