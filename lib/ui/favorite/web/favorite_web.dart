import 'package:flutter/material.dart';

class FavoriteWeb extends StatefulWidget {
  const FavoriteWeb({super.key});

  @override
  State<FavoriteWeb> createState() => _FavoriteWebState();
}

class _FavoriteWebState extends State<FavoriteWeb> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('favorite Screen for web Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
