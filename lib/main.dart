import 'package:flutter/material.dart';
import 'package:practice_1/ui/bookings/mobile/book_details_mobile.dart';
import 'package:practice_1/ui/home/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actiday',
      home: BookDetailsMobile(),
    );
  }
}