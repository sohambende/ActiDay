// To parse this JSON data, do
//
//     final booking = bookingFromJson(jsonString);

import 'dart:convert';

Booking bookingFromJson(String str) => Booking.fromJson(json.decode(str));

String bookingToJson(Booking data) => json.encode(data.toJson());

class Booking {
  final List<Past> upcoming;
  final List<Past> past;

  Booking({
    required this.upcoming,
    required this.past,
  });

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    upcoming: List<Past>.from(json["upcoming"].map((x) => Past.fromJson(x))),
    past: List<Past>.from(json["past"].map((x) => Past.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "upcoming": List<dynamic>.from(upcoming.map((x) => x.toJson())),
    "past": List<dynamic>.from(past.map((x) => x.toJson())),
  };
}

class Past {
  final String id;
  final String image;
  final String title;
  final List<String> subTitle;
  final String date;
  final int credit;

  Past({
    required this.id,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.date,
    required this.credit,
  });

  factory Past.fromJson(Map<String, dynamic> json) => Past(
    id: json["id"],
    image: json["image"],
    title: json["title"],
    subTitle: List<String>.from(json["sub_title"].map((x) => x)),
    date: json["date"],
    credit: json["credit"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "title": title,
    "sub_title": List<dynamic>.from(subTitle.map((x) => x)),
    "date": date,
    "credit": credit,
  };
}
