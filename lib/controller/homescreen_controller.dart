import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/view/screen/home.dart';
import 'package:flutter_application_1/view/screen/offers.dart';
import 'package:flutter_application_1/view/screen/sections.dart';
import 'package:flutter_application_1/view/screen/setting.dart';
import 'package:get/get.dart';

abstract class HomescreenController extends GetxController {
  changepag(int i);
}

class HomescreenControllerImp extends HomescreenController {
  int curentpage = 0;
  List<Widget> listpage = [Home(), Sections(), Settings(), OffersScreen()];
  List<String> listbuttontext = ['Home', 'Sections', 'Setting', 'Offers'];
  List<IconData> listicon = [
    Icons.home_outlined,
    Icons.category_outlined,
    Icons.settings_outlined,
    Icons.local_offer_outlined,
  ];
  @override
  changepag(int i) {
    curentpage = i;
    update();
  }
}
