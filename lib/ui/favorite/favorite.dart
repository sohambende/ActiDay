import 'package:flutter/material.dart';
import 'package:practice_1/ui/favorite/mobile/favorite_mobile.dart';
import 'package:practice_1/ui/favorite/web/favorite_web.dart';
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
