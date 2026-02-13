import 'package:actiday/ui/skeleton/mobile/skeleton_mobile.dart';
import 'package:actiday/ui/skeleton/web/skeleton_web.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Skeleton extends StatelessWidget {
  const Skeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => SkeletonMobile(),
      desktop: (context) => SkeletonWeb(),
    );
  }
}
