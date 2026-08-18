import 'package:flutter/material.dart';

const kPrimaryColor = Color(0xFF3799FB);
const kSecondaryColor = Color(0xFF2B374F);
const kDarkColor = Color(0xFF000714);
const kBodyTextColor = Color(0xFF979DAC);
const kBgColor = Color(0xFF001233);

const kDefaultPadding = 20.0;

// Responsive breakpoints
const kMobileBreakpoint = 850.0;
const kTabletBreakpoint = 1024.0;

// Returns the horizontal padding that best fits the current device width.
double kResponsivePadding(BuildContext context) {
  final double width = MediaQuery.sizeOf(context).width;
  if (width < kMobileBreakpoint) return 12.0;
  if (width < kTabletBreakpoint) return 16.0;
  return kDefaultPadding;
}
