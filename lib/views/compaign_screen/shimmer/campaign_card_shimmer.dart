import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';

class CampaignCardShimmer extends StatelessWidget {
  const CampaignCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.backgroundDarkColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: ColorConstants.lightBorderColor,
        ),
      ),
      child: Shimmer.fromColors(
        baseColor: ColorConstants.shimmerDarkColor,
        highlightColor: ColorConstants.mediumGrayColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TOP SECTION
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// IMAGE
                _shimmerBox(
                  height: 56,
                  width: 56,
                  radius: 8,
                ),

                const SizedBox(width: 14),

                /// TITLE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _shimmerBox(
                        height: 16,
                        width: double.infinity,
                        radius: 6,
                      ),

                      const SizedBox(height: 10),

                      _shimmerBox(
                        height: 12,
                        width: 140,
                        radius: 6,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                /// STATUS
                _shimmerBox(
                  height: 34,
                  width: 90,
                  radius: 30,
                ),
              ],
            ),

            const SizedBox(height: 28),

            /// SPEND LABEL
            _shimmerBox(
              height: 12,
              width: 100,
              radius: 6,
            ),

            const SizedBox(height: 12),

            /// AMOUNT
            _shimmerBox(
              height: 22,
              width: 180,
              radius: 6,
            ),

            const SizedBox(height: 20),

            /// PROGRESS BAR
            _shimmerBox(
              height: 10,
              width: double.infinity,
              radius: 30,
            ),

            const SizedBox(height: 28),

            /// METRICS
            Row(
              children: [
                Expanded(child: _metricShimmer()),
                const SizedBox(width: 16),
                Expanded(child: _metricShimmer()),
                const SizedBox(width: 16),
                Expanded(child: _metricShimmer()),
              ],
            ),

            const SizedBox(height: 28),

            /// BOTTOM SECTION
            Row(
              children: [
                Expanded(child: _bottomShimmer()),
                const SizedBox(width: 16),
                Expanded(child: _bottomShimmer()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricShimmer() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorConstants.shimmerCardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _shimmerBox(
            height: 18,
            width: 18,
            radius: 20,
          ),

          const SizedBox(height: 14),

          _shimmerBox(
            height: 16,
            width: 60,
            radius: 6,
          ),

          const SizedBox(height: 8),

          _shimmerBox(
            height: 12,
            width: 80,
            radius: 6,
          ),
        ],
      ),
    );
  }

  Widget _bottomShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _shimmerBox(
          height: 12,
          width: 90,
          radius: 6,
        ),

        const SizedBox(height: 10),

        _shimmerBox(
          height: 14,
          width: 130,
          radius: 6,
        ),
      ],
    );
  }

  Widget _shimmerBox({
    required double height,
    required double width,
    double radius = 8,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: ColorConstants.whiteColor,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}