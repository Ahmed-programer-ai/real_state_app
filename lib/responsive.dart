import 'package:flutter/material.dart';
import 'package:real_state_app/constants.dart';

/// Helper class to determine the current device form factor.
class Responsive {
  /// Mobile: width < [kMobileBreakpoint] (e.g. phones).
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < kMobileBreakpoint;

  /// Tablet: width between [kMobileBreakpoint] and [kTabletBreakpoint].
  static bool isTablet(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    return width >= kMobileBreakpoint && width < kTabletBreakpoint;
  }

  /// Desktop / large screen: width >= [kTabletBreakpoint].
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= kTabletBreakpoint;
}
