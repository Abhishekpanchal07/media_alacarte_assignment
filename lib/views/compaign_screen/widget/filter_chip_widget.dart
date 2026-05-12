import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class FilterChipWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterChipWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: isSelected
              ? ColorConstants.cyanBlueBorderColor
              : ColorConstants.backgroundDarkColor,
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : ColorConstants.lightBorderColor,
          ),
        ),
        child: ResponsiveText(
          title,
          style: textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? ColorConstants.whiteColor
                : ColorConstants.subtitleTextColor,
            fontSize: 16,
            
          ),
        ),
      ),
    );
  
  }
}