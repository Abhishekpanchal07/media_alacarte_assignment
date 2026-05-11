import 'package:flutter/widgets.dart';

/// Production-ready responsive utility for large-scale applications.
///
/// Improvements over base version:
/// - Handles foldables / shortestSide detection for breakpoints
/// - Respects system text scaling for accessibility
/// - Height scaling based on aspect ratio for consistency
/// - Precomputed scaling factors for performance
/// - Safer keyboard handling (avoids nav bar false positives)
/// - Cleaned safe area handling
class ResponsiveConfig {
  /// Private constructor — use via [BuildContext] extension
  ResponsiveConfig._(this._mediaQuery)
    : _widthFactor = _mediaQuery.size.width / _baseWidth,
      _heightFactor = (_mediaQuery.size.width * _baseAspectRatio) / _baseHeight;

  final MediaQueryData _mediaQuery;

  // 🎯 Base design size — match your Figma/Sketch design dimensions
  static const double _baseWidth = 402.0;
  static const double _baseHeight = 874.0;
  static const double _baseAspectRatio = _baseHeight / _baseWidth;

  // 📱 Breakpoints
  static const double _tabletBreakpoint = 768.0;
  static const double _desktopBreakpoint = 1024.0;

  // ✅ Precomputed scaling factors
  final double _widthFactor;
  final double _heightFactor;

  /// Screen width & height in logical pixels
  double get screenWidth => _mediaQuery.size.width;
  double get screenHeight => _mediaQuery.size.height;

  /// Available height excluding keyboard
  double get availableHeight =>
      screenHeight -
      (isKeyboardVisible ? keyboardHeight : 0); // avoid nav bar false positives

  /// Keyboard info
  bool get isKeyboardVisible => _mediaQuery.viewInsets.bottom > 100;
  double get keyboardHeight =>
      isKeyboardVisible ? _mediaQuery.viewInsets.bottom : 0;

  /// Device category
  bool get isTablet => _mediaQuery.size.shortestSide >= _tabletBreakpoint;
  bool get isDesktop => _mediaQuery.size.shortestSide >= _desktopBreakpoint;
  bool get isMobile => !isTablet;

  /// Scale width proportionally
  double scaleWidth(double width) => width * _widthFactor;

  /// Scale height proportionally (aspect-ratio consistent)
  double scaleHeight(double height) => height * _heightFactor;

  /// scale height according to device screen
  double scaleHeightt(BuildContext context, double inputHeight) {
    // Define your design baseline height (for example, iPhone X = 812)
    const double baseHeight = 812.0;

    final screenHeight = MediaQuery.of(context).size.height;
    return (inputHeight / baseHeight) * screenHeight;
  }

  /// Scale size (width-based, consistent for square UI elements)
  double scaleSize(double size) => size * _widthFactor;

  /// Scale font size — respects system text scaling & orientation
  /*   double scaleFont(double fontSize) {
    final shortestSide = _mediaQuery.size.shortestSide;
    final baseSide = _baseWidth; // keep your design baseline width

    final factor = shortestSide / baseSide;

    final scaledFont = _mediaQuery.textScaler
        .scale(fontSize * factor)
        .clamp(10.0, 32.0);

    return scaledFont;
  } */
  double scaleFont(double fontSize) {
    final shortestSide = _mediaQuery.size.shortestSide;
    final baseSide = _baseWidth;

    double factor = shortestSide / baseSide;

    if (isTablet) {
      // 🔑 Cap font growth on tablets
      factor = factor.clamp(1.0, 1.1);
    } else if (isDesktop) {
      // 🔑 Even smaller cap for desktops
      factor = factor.clamp(1.0, 1.1);
    } else {
      // phones
      factor = factor.clamp(0.8, 1.1);
    }

    final scaledFont = _mediaQuery.textScaler
        .scale(fontSize * factor)
        .clamp(10.0, 32.0); // also clamp final size

    return scaledFont;
  }

  /// Common spacing values
  double get spacing4 => scaleSize(4);
  double get spacing8 => scaleSize(8);
  double get spacing10 => scaleSize(10);
  double get spacing12 => scaleSize(12);
  double get spacing16 => scaleSize(16);
  double get spacing18 => scaleSize(18);
  double get spacing20 => scaleSize(20);
  double get spacing30 => scaleSize(30);
  double get spacing25 => scaleSize(25);
  double get spacing24 => scaleSize(24);
  double get spacing32 => scaleSize(32);
  double get spacing40 => scaleSize(40);
  double get spacing48 => scaleSize(48);
  double get spacing64 => scaleSize(64);

  /// Adaptive spacing (e.g., when keyboard is visible)
  double adaptiveSpacing(double baseSpacing) =>
      scaleSize(isKeyboardVisible ? baseSpacing * 0.7 : baseSpacing);

  /// Safe area insets (logical pixels)
  EdgeInsets get safeAreaInsets => _mediaQuery.padding;

  /// Default content padding
  EdgeInsets get contentPadding => EdgeInsets.only(
    left: spacing16,
    right: spacing16,
    top: safeAreaInsets.top + spacing8,
    bottom: isKeyboardVisible ? spacing8 : spacing16,
  );

  /// Debug info — dev only
  Map<String, dynamic> get debugInfo => {
    'screenWidth': screenWidth,
    'screenHeight': screenHeight,
    'availableHeight': availableHeight,
    'widthFactor': _widthFactor,
    'heightFactor': _heightFactor,
    'isKeyboardVisible': isKeyboardVisible,
    'deviceCategory': isDesktop ? 'desktop' : (isTablet ? 'tablet' : 'mobile'),
    'textScaleFactor': _mediaQuery.textScaler,
  };
}

/// BuildContext extension for easy usage
extension ResponsiveExtension on BuildContext {
  ResponsiveConfig get responsive => ResponsiveConfig._(MediaQuery.of(this));

  double rw(double width) => responsive.scaleWidth(width);
  double rh(double height) => responsive.scaleHeight(height);
  double rs(double size) => responsive.scaleSize(size);
  double rf(double fontSize) => responsive.scaleFont(fontSize);
}

/// Optional mixin for non-Widget classes
mixin ResponsiveMixin {
  ResponsiveConfig responsive(BuildContext context) => context.responsive;
  double scaleWidth(BuildContext context, double width) => context.rw(width);
  double scaleHeight(BuildContext context, double height) => context.rh(height);
  double scaleSize(BuildContext context, double size) => context.rs(size);
  double scaleFont(BuildContext context, double fontSize) =>
      context.rf(fontSize);
}
