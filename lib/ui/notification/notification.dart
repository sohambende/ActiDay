import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Text('notification Screen Here', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
