import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/core/constant/color.dart';

class SearchWidget extends StatelessWidget {
  final void Function(String)? onChanged;
  final void Function()? onPressedSearch;
  final TextEditingController mycontroller;

  SearchWidget({
    super.key,
    required this.mycontroller,
    required this.onChanged,
    required this.onPressedSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColor.backgroundcolor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // أيقونة البحث
          Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: IconButton(
              icon: Icon(
                Icons.search_rounded,

                color: AppColor.primaryColor,
                size: 24,
              ),
              onPressed: onPressedSearch,
            ),
          ),

          // ✏️ حقل النص
          Expanded(
            child: SizedBox(
              height: 50,
              child: TextFormField(
                controller: mycontroller,
                onChanged: onChanged,
                cursorColor: AppColor.primaryColor,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.color6,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  hintText: "ابحث عن منتج أو فئة...",
                  hintStyle: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.mic_none_rounded, color: Colors.grey.shade600),
          ),

          //  زر الفلترة
          Container(
            margin: const EdgeInsets.only(right: 8, left: 8),
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              onPressed: () {
                // TODO: افتح شاشة الفلترة
              },
              icon: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
