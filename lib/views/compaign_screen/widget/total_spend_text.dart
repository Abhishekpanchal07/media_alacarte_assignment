import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class TotalSpendText extends StatelessWidget {
  const TotalSpendText({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return ResponsiveText(
      StringConstants.totalSpend,
      style: textTheme.bodyMedium?.copyWith(fontSize: 14),
    );
  }
}
