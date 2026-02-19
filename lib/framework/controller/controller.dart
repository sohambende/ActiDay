import 'package:flutter/material.dart';
import 'package:practice_1/framework/repository/models/page_model.dart';
import 'package:practice_1/ui/bookings/bookings.dart';
import 'package:practice_1/ui/explore/explore.dart';
import 'package:practice_1/ui/favorite/favorite.dart';
import 'package:practice_1/ui/home/home.dart';

class ControllerScreen {
  List<PageModel> screenList = [
    PageModel(
      name: 'Home',
      icon: Icon(Icons.home),
      body: Home(),
      drawer: Drawer(),
    ),
    PageModel(
      name: 'Bookings',
      icon: Icon(Icons.shopping_bag_outlined),
      body: Bookings(),
      drawer: Drawer(),
    ),
    PageModel(
      name: 'Explore',
      icon: Icon(Icons.explore_outlined),
      body: Explore(),
      drawer: Drawer(),
    ),
    PageModel(
      name: 'FAvorite',
      icon: Icon(Icons.favorite_outline),
      body: Favorite(),
      drawer: Drawer(),
    ),
  ];
}
