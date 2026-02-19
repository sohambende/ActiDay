import 'package:flutter/material.dart';

class PageModel {
  String name;
  Widget body;
  Icon icon;
  Widget drawer;

  PageModel({
    required this.name,
    required this.icon,
    required this.body,
    required this.drawer,
  });
}
