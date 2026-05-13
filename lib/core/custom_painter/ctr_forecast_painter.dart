import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';

class CtrForecastPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    /// HISTORY AREA
    final historyAreaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          ColorConstants.shimmerHistoryAreaTopColor,
          ColorConstants.transparentColor,
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      )
      ..style = PaintingStyle.fill;

    /// HISTORY LINE
    final historyLinePaint = Paint()
      ..color = ColorConstants.shimmerHistoryLineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    /// FORECAST AREA
    final forecastAreaPaint = Paint()
      ..color = ColorConstants.shimmerForecastAreaColor
      ..style = PaintingStyle.fill;

    /// FORECAST DASHED LINE
    final forecastLinePaint = Paint()
      ..color = ColorConstants.shimmerForecastLineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    /// ================= HISTORY PATH =================

    final historyPath = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(
        size.width * 0.12,
        size.height * 0.45,
        size.width * 0.25,
        size.height * 0.48,
      )
      ..quadraticBezierTo(
        size.width * 0.38,
        size.height * 0.52,
        size.width * 0.52,
        size.height * 0.42,
      );

    final historyAreaPath = Path.from(historyPath)
      ..lineTo(size.width * 0.52, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(historyAreaPath, historyAreaPaint);
    canvas.drawPath(historyPath, historyLinePaint);

    /// ================= FORECAST AREA =================

    final confidenceArea = Path()
      ..moveTo(size.width * 0.52, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.35,
        size.width,
        size.height * 0.45,
      )
      ..lineTo(size.width, size.height * 0.60)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.52,
        size.width * 0.52,
        size.height * 0.40,
      )
      ..close();

    canvas.drawPath(confidenceArea, forecastAreaPaint);

    /// ================= FORECAST DASHED =================

    final forecastPath = Path()
      ..moveTo(size.width * 0.52, size.height * 0.34)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.46,
        size.width,
        size.height * 0.54,
      );

    _drawDashedPath(
      canvas,
      forecastPath,
      forecastLinePaint,
    );
  }

  void _drawDashedPath(
    Canvas canvas,
    Path path,
    Paint paint,
  ) {
    const dashWidth = 7;
    const dashSpace = 6;

    for (final metric in path.computeMetrics()) {
      double distance = 0;

      while (distance < metric.length) {
        final nextDistance = distance + dashWidth;

        canvas.drawPath(
          metric.extractPath(distance, nextDistance),
          paint,
        );

        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}