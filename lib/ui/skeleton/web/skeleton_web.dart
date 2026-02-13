import 'package:actiday/ui/homepage/web/homepage_web.dart';
import 'package:actiday/ui/skeleton/helper/web_appbar.dart';
import 'package:actiday/ui/skeleton/helper/web_footer.dart';
import 'package:flutter/material.dart';

class SkeletonWeb extends StatefulWidget {
  const SkeletonWeb({super.key});

  @override
  State<SkeletonWeb> createState() => _SkeletonWebState();
}

class _SkeletonWebState extends State<SkeletonWeb> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WebAppbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomepageWeb(),
            WebFooter(),
          ],
        ),
      ),
    );
  }
}
