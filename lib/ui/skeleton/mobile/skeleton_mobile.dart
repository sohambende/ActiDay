import 'package:actiday/framework/controller/skeleton_controller.dart';
import 'package:actiday/ui/skeleton/helper/custom_appbar.dart';
import 'package:flutter/material.dart';

class SkeletonMobile extends StatefulWidget {
  const SkeletonMobile({super.key});

  @override
  State<SkeletonMobile> createState() => _SkeletonMobileState();
}

class _SkeletonMobileState extends State<SkeletonMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyCustomAppbar(loc: 'Pune'),
      drawer: Drawer(),
      body: SkeletonController.screens[SkeletonController.currentIndex].body,
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.blueGrey,
        currentIndex: SkeletonController.currentIndex,
        onTap: (value) {
          setState(() {
            SkeletonController.currentIndex = value ;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: 'Favorites',
          ),
        ],
      )
    );
  }
}
