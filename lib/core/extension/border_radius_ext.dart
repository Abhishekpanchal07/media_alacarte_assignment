
import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';

extension BorderRadiusExtension on BorderRadius {
  BoxDecoration toBoxDecoration() {
    return BoxDecoration(
      color: ColorConstants.whiteColor,
      borderRadius: this,
    );
  }
}