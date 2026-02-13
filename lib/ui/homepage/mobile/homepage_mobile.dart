import 'package:actiday/ui/utils/common_widgets.dart';
import 'package:actiday/ui/utils/widgets/custom_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomePageMobile extends StatefulWidget {
  const HomePageMobile({super.key});

  @override
  State<HomePageMobile> createState() => _HomePageMobileState();
}

class _HomePageMobileState extends State<HomePageMobile> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            CarouselSlider(
              options: CarouselOptions(
                height: 150,
                enlargeCenterPage: true,
                autoPlay: true,
                // enableInfiniteScroll: true,
                autoPlayCurve: Curves.fastOutSlowIn,
                autoPlayAnimationDuration: Duration(milliseconds: 900),
                viewportFraction: 1,
                // aspectRatio: 16 / 9,
              ),
              items: List.generate(4, (index) {
                return Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  // height: 30,
                  decoration: BoxDecoration(
                    // color: Colors.red,
                    image: DecorationImage(
                      image: AssetImage("assets/images/home.png"),
                      fit: BoxFit.fill,
                      //alignment: Alignment(0.1, 0),
                    ),
                    borderRadius: BorderRadiusGeometry.circular(15),
                  ),
                );
              }),
            ),
            SizedBox(height: 20),
            CustomText(
              text: CommonWidgets.strActLife,
              size: 20,
              weight: FontWeight.bold,
            ),
            CustomText(text: CommonWidgets.strActLifeDesc),
            SizedBox(height: 20),
            CustomText(
              text: CommonWidgets.strCategory,
              size: 20,
              weight: FontWeight.bold,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  // width: 75,
                  height: 125,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width * 0.45,
                  // height: 30,
                  decoration: BoxDecoration(
                    // color: Colors.red,
                    image: DecorationImage(
                      image: AssetImage("assets/images/fitness.png"),
                      fit: BoxFit.fill,
                      //alignment: Alignment(0.1, 0),
                    ),
                    borderRadius: BorderRadiusGeometry.circular(15),
                  ),
                ),
                Container(
                  //width: 75,
                  height: 125,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width * 0.45,
                  // height: 30,
                  decoration: BoxDecoration(
                    // color: Colors.red,
                    image: DecorationImage(
                      image: AssetImage("assets/images/spa.png"),
                      fit: BoxFit.fill,
                      //alignment: Alignment(0.1, 0),
                    ),
                    borderRadius: BorderRadiusGeometry.circular(15),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                CustomText(
                  text: CommonWidgets.strTopClass,
                  size: 20,
                  weight: FontWeight.bold,
                ),
                Spacer(),
                InkWell(
                  child: CustomText(text: CommonWidgets.strSeeAll),
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 20),
            ListView.builder(
             shrinkWrap: true,
              itemCount: 5,
                itemBuilder: (BuildContext context , int index) {
                  return Container(
                    height: MediaQuery
                        .of(context)
                        .size
                        .height * 0.8,
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    decoration: BoxDecoration(
                      color: Colors.red,
                    borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Image.asset(
                              'assets/images/ladyGym.png',
                              fit: BoxFit.fitWidth,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        text: CommonWidgets.strWgtLift,
                                        size: 20,
                                      ),
                                      Spacer(),
                                      Text('4.5', style: TextStyle(fontSize: 20)),
                                      Icon(Icons.star_border_purple500_outlined),
                                    ],
                                  ),
                                  CustomText(text: CommonWidgets.strLadyFit),
                                  Row(
                                    children: [
                                      Icon(Icons.location_on_outlined),
                                      CustomText(text: CommonWidgets.strLocDist),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          child: IconButton(
                            onPressed: () {
                              // setState(() {});
                            },
                            icon: Icon(Icons.favorite_outline , color: Colors.red,),
                          ),
                        ),
                      ],
                    ),
                  );
                },
            ),
           // SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
