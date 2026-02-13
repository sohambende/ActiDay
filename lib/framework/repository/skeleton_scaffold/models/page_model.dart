import 'package:flutter/widgets.dart';

class PageModel {
  String name;
  String title;
  Icon icon;
  Widget body;

  PageModel({
    required this.name,
    required this.title,
    required this.icon,
    required this.body,
  });
}
