import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/view/widget/auth/custoumbutton.dart';
import 'package:get/get.dart';

class RoundedImage extends GetView<HomeController> {
  const RoundedImage({super.key, this.onPressed, required this.imageUrl});

  final VoidCallback? onPressed;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return
    // GestureDetector(
    //   onTap: onPressed,
    //   child: Container(
    //     decoration: BoxDecoration(
    //       color: color,
    //       borderRadius: BorderRadius.circular(10.0),
    //     ),
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Container(
          width: 150,
          //height: 150,//
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),

          // margin: EdgeInsets.only(right: 5),
          // padding: EdgeInsets.all(20),
          // child: ClipRRect(
          //   child: Image.asset(imageUrl, ),
          //   borderRadius: BorderRadius.all(Radius.circular(20)),
          // ),
        ),

        SizedBox(width: 100),
        Container(
          child: Padding(
            padding: EdgeInsets.only(left: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40),
                Text(
                  "New Collection\nflash Sale Up to 40%\noff this weekend",

                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColor.backgroundcolor,
                    shadows: [
                      Shadow(
                        blurRadius: 5,
                        color: Colors.black45,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(right: 30),
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppColor.color5,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Custoumbutton(
                      text: 'Shop Now',

                      textcolor: AppColor.backgroundcolor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
