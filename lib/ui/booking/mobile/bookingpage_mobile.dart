import 'package:flutter/material.dart';

class BookingPageMobile extends StatefulWidget {
  const BookingPageMobile({super.key});

  @override
  State<BookingPageMobile> createState() => _BookingPageMobileState();
}

class _BookingPageMobileState extends State<BookingPageMobile> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('Booking Screen for mobile Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
