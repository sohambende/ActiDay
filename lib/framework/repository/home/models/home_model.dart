// To parse this JSON data, do
//
//     final home = homeFromJson(jsonString);

import 'dart:convert';

Home homeFromJson(String str) => Home.fromJson(json.decode(str));

String homeToJson(Home data) => json.encode(data.toJson());

class Home {
  final List<Banner> banner;
  final List<Category> categories;
  final List<TopClass> topClass;

  Home({
    required this.banner,
    required this.categories,
    required this.topClass,
  });

  factory Home.fromJson(Map<String, dynamic> json) => Home(
    banner: List<Banner>.from(json["banner"].map((x) => Banner.fromJson(x))),
    categories: List<Category>.from(json["categories"].map((x) => Category.fromJson(x))),
    topClass: List<TopClass>.from(json["top_class"].map((x) => TopClass.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "banner": List<dynamic>.from(banner.map((x) => x.toJson())),
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
    "top_class": List<dynamic>.from(topClass.map((x) => x.toJson())),
  };
}

class Banner {
  final String bannerId;
  final String image;
  final String bannerTitle;
  final String bannerSubTitle;

  Banner({
    required this.bannerId,
    required this.image,
    required this.bannerTitle,
    required this.bannerSubTitle,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
    bannerId: json["banner_id"],
    image: json["image"],
    bannerTitle: json["banner_title"],
    bannerSubTitle: json["banner_sub_title"],
  );

  Map<String, dynamic> toJson() => {
    "banner_id": bannerId,
    "image": image,
    "banner_title": bannerTitle,
    "banner_sub_title": bannerSubTitle,
  };
}

class Category {
  final String categoryId;
  final String image;
  final String categoryName;

  Category({
    required this.categoryId,
    required this.image,
    required this.categoryName,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    categoryId: json["category_id"],
    image: json["image"],
    categoryName: json["category_name"],
  );

  Map<String, dynamic> toJson() => {
    "category_id": categoryId,
    "image": image,
    "category_name": categoryName,
  };
}

class TopClass {
  final String id;
  final String image;
  final bool isFavourite;
  final String title;
  final String subTitle;
  final String address;
  final String distance;
  final int rating;

  TopClass({
    required this.id,
    required this.image,
    required this.isFavourite,
    required this.title,
    required this.subTitle,
    required this.address,
    required this.distance,
    required this.rating,
  });

  factory TopClass.fromJson(Map<String, dynamic> json) => TopClass(
    id: json["id"],
    image: json["image"],
    isFavourite: json["is_favourite"],
    title: json["title"],
    subTitle: json["sub_title"],
    address: json["address"],
    distance: json["distance"],
    rating: json["rating"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "is_favourite": isFavourite,
    "title": title,
    "sub_title": subTitle,
    "address": address,
    "distance": distance,
    "rating": rating,
  };
}
