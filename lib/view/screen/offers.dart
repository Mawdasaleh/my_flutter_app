import 'package:flutter/material.dart';

import 'package:flutter_application_1/controller/offers_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/view/screen/home.dart';

import 'package:flutter_application_1/view/widget/items/itemscardOffers.dart';
import 'package:flutter_application_1/view/widget/search.dart';
import 'package:get/get.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OffersController controller = Get.put(OffersController());

    return GetBuilder<OffersController>(
      builder: (controller) => Container(
        padding: EdgeInsets.symmetric(horizontal: 15),

        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            SearchWidget(
              mycontroller: controller.search!,
              onChanged: (val) {
                controller.checkSearch(val);
              },
              onPressedSearch: () {
                controller.onSearchItems();
              },
            ),
            const SizedBox(height: 20),

            !controller.isSearch
                ? OffersItemscard()
                : ListItemsSearch(listdatamodel: controller.listdata),
          ],
        ),
      ),
    );
  }
}
