import 'package:flutter/widgets.dart';

/// Lightweight screen-scaling helper to keep spacing and text sizes
/// proportional across devices without introducing an external dependency.
class ResponsiveScale {
  const ResponsiveScale({
    required this.size,
    this.baseWidth = 390,
    this.baseHeight = 844,
    this.minFactor = 0.85,
    this.maxFactor = 1.20,
  });

  final Size size;
  final double baseWidth;
  final double baseHeight;
  final double minFactor;
  final double maxFactor;

  double get _widthFactor =>
      (size.width / baseWidth).clamp(minFactor, maxFactor);
  double get _heightFactor =>
      (size.height / baseHeight).clamp(minFactor, maxFactor);

  double spacing(double value) => value * _widthFactor;
  double vSpacing(double value) => value * _heightFactor;
  double font(double value) => value * _widthFactor;
  double radius(double value) => value * _widthFactor;

  EdgeInsets insetAll(double value) => EdgeInsets.all(spacing(value));
  EdgeInsets insetSymmetric({double h = 0, double v = 0}) =>
      EdgeInsets.symmetric(horizontal: spacing(h), vertical: vSpacing(v));
}

extension ResponsiveContext on BuildContext {
  ResponsiveScale get rs => ResponsiveScale(size: MediaQuery.sizeOf(this));
}
