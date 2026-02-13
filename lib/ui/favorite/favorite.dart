import 'package:actiday/ui/favorite/mobile/favorite_mobile.dart';
import 'package:actiday/ui/favorite/web/favorite_web.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Favorite extends StatelessWidget {
  const Favorite({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => FavoriteMobile(),
      desktop: (context) => FavoriteWeb(),
    );
  }
}
