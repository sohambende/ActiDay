import 'package:flutter/material.dart';

class FavoriteMobile extends StatefulWidget {
  const FavoriteMobile({super.key});

  @override
  State<FavoriteMobile> createState() => _FavoriteMobileState();
}

class _FavoriteMobileState extends State<FavoriteMobile> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('favorite Screen for mobile Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
