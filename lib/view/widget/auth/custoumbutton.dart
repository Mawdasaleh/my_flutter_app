import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constant/color.dart';

class Custoumbutton extends StatelessWidget {
  const Custoumbutton({
    Key? key,
    required this.text,
    this.onPressed,
    this.height,
    this.width,
    this.color,
    required this.textcolor,
  }) : super(key: key);
  final String text;
  final double? height;
  final double? width;
  final Color? color;
  final Color textcolor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 30),
      // decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: AppColor.backgroundcolor,
          foregroundColor: AppColor.backgroundcolor,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: AppColor.primaryColor,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}
