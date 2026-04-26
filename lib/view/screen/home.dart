import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';

import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/imageasseet.dart';
import 'package:flutter_application_1/core/localization/changelocal.dart';
import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:flutter_application_1/linkapi.dart';
import 'package:flutter_application_1/view/widget/appbar.dart';
import 'package:flutter_application_1/view/widget/home/categories.dart';

import 'package:flutter_application_1/view/widget/home/slider.dart';
import 'package:flutter_application_1/view/widget/home/text.dart';
import 'package:flutter_application_1/view/widget/items/itemscardOffers.dart';
import 'package:flutter_application_1/view/widget/search.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    //Get.put(HomeControllerImp());
    final controller = Get.find<HomeControllerImp>();
    Get.put(LocaleController());

    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: ListView(
          scrollDirection: Axis.vertical,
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
            SizedBox(height: 20),
            HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: !controller.isSearch
                  ? Column(
                      children: [
                        CarusSlider(
                          banners: [
                            Imageasseet.banner2,
                            Imageasseet.banner3,
                            Imageasseet.banner4,
                            Imageasseet.banner1,
                          ],
                        ),

                        TextWidget(title: 'التصنيفات'),

                        Categories(),

                        TextWidget(title: 'عروض وخصومات'),
                      ],
                    )
                  : ListItemsSearch(listdatamodel: controller.listdata),
            ),
          ],
        ),
      ),
    );
  }
}

class ListItemsSearch extends GetView<HomeControllerImp> {
  final List<ItemsModel> listdatamodel;
  const ListItemsSearch({Key? key, required this.listdatamodel})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: listdatamodel.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            controller.goToPageProductDetails(listdatamodel[index]);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            child: Card(
              color: Colors.white,
              child: Container(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(
                      child: CachedNetworkImage(
                        imageUrl:
                            "${AppLink.imageitems}/${listdatamodel[index].itemsImagge}",
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: ListTile(
                        title: Text(listdatamodel[index].itemsName!),
                        subtitle: Text(listdatamodel[index].categoriesName!),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
