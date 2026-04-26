import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/core/constant/color.dart';

class TextWidget extends StatelessWidget {
  final String title;
  TextWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          color: AppColor.color5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
