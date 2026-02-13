import 'package:actiday/ui/homepage/mobile/homepage_mobile.dart';
import 'package:actiday/ui/homepage/web/homepage_web.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => HomePageMobile(),
      desktop: (context) => HomepageWeb(),
    );
  }
}
