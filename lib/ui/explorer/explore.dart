import 'package:flutter/material.dart';
import 'package:actiday/ui/explorer/mobile/explorer_mobile.dart';
import 'package:actiday/ui/explorer/web/explorer_web.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => ExplorerMobile(),
      desktop: (context) => ExplorerWeb(),
    );
  }
}
