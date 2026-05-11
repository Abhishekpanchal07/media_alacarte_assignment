import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/utils/responsive_config.dart';

class ResponsiveText extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;
  final bool? isUppercase;

  const ResponsiveText(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.softWrap,
    this.isUppercase,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      isUppercase == true ? data.toUpperCase() : data,
      style: style?.copyWith(
        fontSize: style?.fontSize != null
            ? context.rf(style?.fontSize ?? 14)
            : null,
        fontWeight: style?.fontWeight,
      ),

      textAlign: textAlign,
      softWrap: softWrap,
      overflow: overflow,

      maxLines: maxLines,
    );
  }
}
