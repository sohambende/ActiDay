import 'package:flutter/material.dart';

class BookingPageWeb extends StatefulWidget {
  const BookingPageWeb({super.key});

  @override
  State<BookingPageWeb> createState() => _BookingPageWebState();
}

class _BookingPageWebState extends State<BookingPageWeb> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('Booking Screen for web Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
