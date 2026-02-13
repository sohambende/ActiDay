import 'package:actiday/ui/utils/common_widgets.dart';
import 'package:actiday/ui/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class WebFooter extends StatelessWidget {
  const WebFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 91,
      color: Colors.black87,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomText(text: CommonWidgets.strCpyRgt , color: Colors.white,),
          CustomText(text: CommonWidgets.strTermsConsPolicy , color: Colors.white,),
        ],
      ),
    );
  }
}
