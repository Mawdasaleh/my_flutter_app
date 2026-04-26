import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constant/color.dart';

class Custombuttonappbar extends StatelessWidget {
  void Function() onpressed;
  final IconData icon;
  final String textbutton;

  final bool active;
  Custombuttonappbar({
    super.key,
    required this.icon,
    required this.onpressed,

    required this.textbutton,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onpressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: active == true ? AppColor.primaryColor : AppColor.color5,
          ),
          Text(
            textbutton,
            style: TextStyle(
              color: active == true ? AppColor.primaryColor : AppColor.color5,
            ),
          ),
        ],
      ),
    );
  }
}
