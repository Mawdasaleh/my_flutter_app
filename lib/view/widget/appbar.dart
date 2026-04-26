import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:get/get.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListTile(
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              focusColor: AppColor.backgroundcolor,
              hoverColor: AppColor.backgroundcolor,

              onPressed: () {
                Get.toNamed(AppRoute.homescreen);
              },
              icon: Icon(
                Icons.arrow_back_outlined,
                size: 25,
                color: AppColor.color6,
              ),
            ),
            IconButton(
              focusColor: AppColor.backgroundcolor,
              hoverColor: AppColor.backgroundcolor,

              onPressed: () {},
              icon: Icon(
                Icons.favorite_outline_outlined,
                size: 25,
                color: AppColor.primaryColor,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                dropdownColor: AppColor.backgroundcolor,
                focusColor: AppColor.backgroundcolor,
                icon: Icon(
                  Icons.language_outlined,
                  color: AppColor.color6,
                  size: 25,
                ),

                items: [
                  DropdownMenuItem(
                    value: 'ar',
                    child: Row(
                      children: [
                        CountryFlag.fromCountryCode(
                          'SA',
                          width: 24,
                          height: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'العربية',
                          style: TextStyle(color: AppColor.color6),
                        ),
                      ],
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'en',
                    child: Row(
                      children: [
                        CountryFlag.fromCountryCode(
                          'US',
                          width: 24,
                          height: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'English',
                          style: TextStyle(color: AppColor.color6),
                        ),
                      ],
                    ),
                  ),
                ],
                onChanged: (String? value) {},
              ),
            ),
            IconButton(
              focusColor: AppColor.backgroundcolor,
              hoverColor: AppColor.backgroundcolor,

              onPressed: () {
                Get.toNamed(AppRoute.notification);
              },
              icon: Icon(
                Icons.notifications,
                size: 25,
                color: AppColor.color10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
