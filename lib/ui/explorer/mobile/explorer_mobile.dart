import 'package:flutter/material.dart';

class ExplorerMobile extends StatefulWidget {
  const ExplorerMobile({super.key});

  @override
  State<ExplorerMobile> createState() => _ExplorerMobileState();
}

class _ExplorerMobileState extends State<ExplorerMobile> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('Explorer Screen for mobile Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
