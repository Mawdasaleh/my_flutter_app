import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/imageasseet.dart';


class LogoAuth extends StatelessWidget {
  const LogoAuth({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
 
    CircleAvatar(
        radius: 70,
        backgroundColor: AppColor.primaryColor,
        child: Padding(
          padding: const EdgeInsets.only(top: 20), // Border radius
          // child: ClipOval(
            child:
            Image.asset(Imageasseet.logo),
            ),
          // ),
      );
  }
}