import 'package:actiday/ui/utils/common_widgets.dart';
import 'package:actiday/ui/utils/widgets/custom_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomepageWeb extends StatefulWidget {
  const HomepageWeb({super.key});

  @override
  State<HomepageWeb> createState() => _HomepageWebState();
}

class _HomepageWebState extends State<HomepageWeb> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  width: MediaQuery.of(context).size.width,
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
              text: CommonWidgets.strRoyalSpa,
              weight: FontWeight.bold,
              size: 20,
            ),
            SizedBox(height: 20),
            CustomText(
              text: CommonWidgets.strRoyalSpaDesc,
              size: 12,
              color: Colors.grey,
            ),
            SizedBox(height: 20),
            CustomText(
              text: CommonWidgets.strCategory,
              weight: FontWeight.bold,
              size: 20,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  // width: 75,
                  height: 125,
                  width: MediaQuery.of(context).size.width * 0.45,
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
                  width: MediaQuery.of(context).size.width * 0.45,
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
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: 6,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                 // height: MediaQuery.of(context).size.height * 0.2,
                 // width: MediaQuery.of(context).size.width,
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
                          icon: Icon(Icons.favorite_outline, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
