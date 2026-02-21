import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget isMobileBody;
  final Widget isDesktopBody;
  final Widget? isTabletBody;
  const Responsive({
    super.key,
    required this.isMobileBody,
    required this.isDesktopBody,
    this.isTabletBody,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > 900;
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
