import 'package:flutter/material.dart';

class ExplorerWeb extends StatefulWidget {
  const ExplorerWeb({super.key});

  @override
  State<ExplorerWeb> createState() => _ExplorerWebState();
}

class _ExplorerWebState extends State<ExplorerWeb> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('Booking Screen for web Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
