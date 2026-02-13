import 'package:actiday/framework/repository/skeleton_scaffold/models/page_model.dart';
import 'package:actiday/ui/booking/booking.dart';
import 'package:actiday/ui/explorer/explore.dart';
import 'package:actiday/ui/favorite/favorite.dart';
import 'package:actiday/ui/homepage/homepage.dart';
import 'package:flutter/material.dart';

class SkeletonController {

  static int currentIndex = 0;

  static List<PageModel> screens = [
    PageModel(
      name: 'HomePage',
      title: 'Home',
      icon: Icon(Icons.home),
      body: Homepage(),
    ),
    PageModel(
      name: 'Bookings Page',
      title: 'Booking',
      icon: Icon(Icons.storefront_outlined),
      body: BookingScreen(),
    ),
    PageModel(
      name: 'Explorer Page',
      title: 'Explorer',
      icon: Icon(Icons.explore_outlined),
      body: ExploreScreen(),
    ),
    PageModel(
      name: 'Favorites Screen',
      title: 'Favorite',
      icon: Icon(Icons.favorite_outline),
      body: Favorite(),
    ),
  ];

  // static PageModel selectedScreen = screens.first;

  static void changeScreen(int index) {
    currentIndex = index;
  }
}
