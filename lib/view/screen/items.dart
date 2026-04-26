import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/items_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';

import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/view/screen/home.dart';

import 'package:flutter_application_1/view/widget/appbar.dart';
import 'package:flutter_application_1/view/widget/items/itemscard.dart';
import 'package:flutter_application_1/view/widget/items/listcategoriesitems.dart';

import 'package:flutter_application_1/view/widget/search.dart';
import 'package:get/get.dart';

class Items extends StatelessWidget {
  const Items({super.key});

  @override
  Widget build(BuildContext context) {
    ItemsControllerImp controller = Get.find<ItemsControllerImp>();
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,

      body: RefreshIndicator(
        onRefresh: () async {
          await controller.getitems(controller.cateid!);
        },
        child: Container(
          padding: EdgeInsets.all(15),
          child: ListView(
            children: [
              AppBarWidget(),
              SizedBox(height: 10),
              SearchWidget(
                mycontroller: controller.search!,
                onChanged: (val) {
                  controller.checkSearch(val);
                },
                onPressedSearch: () {
                  controller.onSearchItems();
                },
              ),
              SizedBox(height: 10),

              //   SearchWidget(mycontroller: null,),//
              Listcategoriesitems(),
              GetBuilder<ItemsControllerImp>(
                builder: (controller) => HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget: !controller.isSearch
                      ? Itemscard()
                      : ListItemsSearch(listdatamodel: controller.listdata),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
