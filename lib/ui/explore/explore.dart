import 'package:flutter/material.dart';
import 'package:practice_1/ui/explore/mobile/explore_mobile.dart';
import 'package:practice_1/ui/explore/web/explore_web.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => ExploreMobile(),
      desktop: (context) => ExploreWeb(),
    );
  }
}
