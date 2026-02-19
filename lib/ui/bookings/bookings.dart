import 'package:flutter/material.dart';
import 'package:practice_1/ui/bookings/mobile/booking_mobile.dart';
import 'package:practice_1/ui/bookings/web/booking_web.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Bookings extends StatelessWidget {
  const Bookings({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => BookingMobile(),
      desktop: (context) => BookingWeb(),
    );
  }
}
