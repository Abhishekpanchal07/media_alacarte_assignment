import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';

class CommonStateWidget extends StatelessWidget {
  final CommonStateType stateType;
  final String? title;
  final String? subtitle;
  final VoidCallback? onRetry;

  const CommonStateWidget({
    super.key,
    required this.stateType,
    this.title,
    this.subtitle,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.backgroundDarkColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ColorConstants.lightBorderColor,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (stateType) {
      case CommonStateType.loading:
        return const _LoadingState();

      case CommonStateType.empty:
        return _EmptyState(
          title: title ?? "No data available",
          subtitle:
              subtitle ?? "There is no data to display for this period.",
        );

      case CommonStateType.error:
        return _ErrorState(
          title: title ?? "Failed to load data",
          subtitle: subtitle ?? "Something went wrong",
          onRetry: onRetry,
        );
    }
  }
}

enum CommonStateType {
  loading,
  empty,
  error,
}

/// ================= LOADING =================
class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// TOP SHIMMER LINES
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _shimmerLine(width: 160),
            const SizedBox(height: 14),
            _shimmerLine(width: 200),
            const SizedBox(height: 14),
            _shimmerLine(width: 120),
          ],
        ),

        const SizedBox(height: 40),

        /// LOADER
        const SizedBox(
          height: 38,
          width: 38,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: ColorConstants.cyanBlue,
          ),
        ),

        const SizedBox(height: 40),

        /// BOTTOM CARD
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: ColorConstants.shimmerCardColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              _shimmerLine(width: double.infinity),
              const SizedBox(height: 12),
              _shimmerLine(width: 180),
              const SizedBox(height: 12),
              _shimmerLine(width: 120),
            ],
          ),
        ),
      ],
    );
  }

  Widget _shimmerLine({required double width}) {
    return Container(
      height: 14,
      width: width,
      decoration: BoxDecoration(
        color: ColorConstants.shimmerDarkColor,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}

/// ================= EMPTY =================
class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            color: ColorConstants.emptyIconBackgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.inventory_2_outlined,
            color: ColorConstants.silverGray,
            size: 34,
          ),
        ),

        const SizedBox(height: 24),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: ColorConstants.whiteColor,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: ColorConstants.subtitleTextColor,
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

/// ================= ERROR =================
class _ErrorState extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onRetry;

  const _ErrorState({
    required this.title,
    required this.subtitle,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            color: ColorConstants.errorBackgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.info_outline_rounded,
            color: ColorConstants.crimsonRed,
            size: 36,
          ),
        ),

        const SizedBox(height: 24),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: ColorConstants.whiteColor,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: ColorConstants.subtitleTextColor,
            fontSize: 16,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 24),

        InkWell(
          onTap: onRetry,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: ColorConstants.cyanBlueBorderColor,
              ),
              color: ColorConstants.retryButtonBackgroundColor,
            ),
            child: const Text(
              "Retry",
              style: TextStyle(
                color: ColorConstants.cyanBlue,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}