import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/custom_painter/legend_painter.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';

class Legend extends StatelessWidget {
  final String title;
  final Color color;
  final bool isDashed;
  const Legend({super.key, required this.title, required this.color, required this.isDashed});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return  Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 28,
          child: CustomPaint(
            painter: LegendPainter(color: color, isDashed: isDashed),
          ),
        ),

        const SizedBox(width: 10),

        ResponsiveText(
          title,
          style: textTheme.bodySmall?.copyWith(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}