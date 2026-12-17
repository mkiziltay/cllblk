
import 'package:flutter/material.dart';

class ResponsiveHelper {
  static double width(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double height(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static bool isSmallPhone(BuildContext context) =>
      width(context) < 375;

  static bool isTablet(BuildContext context) =>
      width(context) >= 600;

  static double horizontalPadding(BuildContext context) {
    final w = width(context);

    if (w < 375) return 16;
    if (w < 600) return 20;
    return 28;
  }

  static double cardPadding(BuildContext context) {
    return isSmallPhone(context) ? 12 : 16;
  }

  static double contentMaxWidth(BuildContext context) {
    return isTablet(context) ? 560 : double.infinity;
  }
}
