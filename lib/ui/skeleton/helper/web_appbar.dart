import 'package:actiday/ui/utils/common_widgets.dart';
import 'package:actiday/ui/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class WebAppbar extends StatefulWidget implements PreferredSizeWidget{
  const WebAppbar({super.key});

  @override
  State<WebAppbar> createState() => _WebAppbarState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(100);
}

class _WebAppbarState extends State<WebAppbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('assets/images/logo.png'),
           //SizedBox(width: 200),
           SizedBox(
              width: 420,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {},
                      child: CustomText(
                          text: CommonWidgets.strHome),
                  ),
                  InkWell(
                    onTap: () {},
                    child: CustomText(
                        text: CommonWidgets.strBook),
                  ),InkWell(
                    onTap: () {},
                    child: CustomText(
                        text: CommonWidgets.strExp),
                  ),InkWell(
                    onTap: () {},
                    child: CustomText(
                        text: CommonWidgets.strFav),
                  ),
                ],
              ),
            ),
          //SizedBox(width: 50),
          //Spacer(),
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(onPressed: () {} ,
                    icon: Icon(Icons.search),
                ),
                IconButton(onPressed: () {} ,
                  icon: Icon(Icons.notifications_none),
                ),
                IconButton(onPressed: () {} ,
                  icon: Icon(Icons.person),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
