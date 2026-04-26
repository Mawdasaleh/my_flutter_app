import 'package:flutter/material.dart';

class CirrculerContainer extends StatelessWidget {
  const CirrculerContainer({
    super.key,
    this.width,
    this.height,
    this.radius = 400,
    this.padding = 0,
    this.margin,
    //this.child,//
    this.backgroundColor,
  });
  final double? width, height;
  final double radius;
  final double padding;
  final EdgeInsets? margin;
  //final Widget? child;//
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
      ),
    );
  }
}
