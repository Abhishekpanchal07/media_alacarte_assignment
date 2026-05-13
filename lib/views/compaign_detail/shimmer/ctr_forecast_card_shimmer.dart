import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/custom_painter/ctr_forecast_painter.dart';
import 'package:media_alacarte_assignment/core/extension/border_radius_ext.dart';
import 'package:shimmer/shimmer.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';

class CtrForecastCardShimmer extends StatelessWidget {
  const CtrForecastCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.chartCardBackgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ColorConstants.chartCardBorderColor),
      ),
      child: Shimmer.fromColors(
        baseColor: ColorConstants.shimmerBaseColor,
        highlightColor: ColorConstants.shimmerHighlightColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ================= HEADER =================
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 16,
                          decoration: BoxDecoration(
                            color: ColorConstants.whiteColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        height: 18,
                        width: 18,
                        decoration: const BoxDecoration(
                          color: ColorConstants.whiteColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: ColorConstants.whiteColor,
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 10,
                        width: 55,
                        decoration: BoxDecoration(
                          color: ColorConstants.chartCardBackgroundColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        height: 12,
                        width: 12,
                        decoration: const BoxDecoration(
                          color: ColorConstants.chartCardBackgroundColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// ================= LEGENDS =================
            Wrap(
              spacing: 28,
              runSpacing: 12,
              children: [_legendShimmer(), _legendShimmer()],
            ),

            const SizedBox(height: 24),

            /// CTR LABEL
            Container(
              height: 12,
              width: 60,
              decoration: BoxDecoration(
                color: ColorConstants.whiteColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),

            const SizedBox(height: 20),

            /// ================= CHART =================
            SizedBox(
              height: 320,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  /// LEFT AXIS LABELS
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      3,
                      (index) => Container(
                        width: 36,
                        height: 12,
                        decoration: BoxDecoration(
                          color: ColorConstants.whiteColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  /// GRAPH AREA
                  Expanded(
                    child: Stack(
                      children: [
                        /// GRID LINES
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            4,
                            (index) => Container(
                              height: 1,
                              width: double.infinity,
                              color: ColorConstants.shimmerGridLineColor,
                            ),
                          ),
                        ),

                        /// FORECAST DIVIDER
                        Positioned(
                          left: MediaQuery.of(context).size.width * 0.33,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: 1.2,
                            color: ColorConstants.shimmerForecastDividerColor,
                          ),
                        ),

                        /// GRAPH
                        Positioned.fill(
                          child: CustomPaint(painter: CtrForecastPainter()),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// ================= DATES =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_dateLabel(), _dateLabel(), _dateLabel()],
            ),
          ],
        ),
      ),
    );
  }

  Widget _legendShimmer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 4,
          width: 30,
          decoration: BorderRadius.circular(4).toBoxDecoration(),
        ),

        const SizedBox(width: 10),

        Container(
          height: 10,
          width: 90,
          decoration: BoxDecoration(
            color: ColorConstants.whiteColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }

  Widget _dateLabel() {
    return Container(
      height: 12,
      width: 60,
      decoration: BoxDecoration(
        color: ColorConstants.whiteColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
