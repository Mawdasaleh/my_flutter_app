import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/controller/items_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';

import 'package:flutter_application_1/data/model/categorieesmodel.dart';
import 'package:flutter_application_1/linkapi.dart';
import 'package:get/get.dart';

class Listcategoriesitems extends GetView<ItemsControllerImp> {
  const Listcategoriesitems({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsControllerImp>(
      builder: (controller) {
        if (controller.categories.isEmpty) {
          return const Center(child: Text("لا توجد عناصر"));
        }
        return SizedBox(
          height: 100,
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemCount: controller.categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              // final category = controller.categoriess[index];//
              return CategoriesItmsMod(
                categoriesmodel: CategoriesModel.fromJson(
                  controller.categories[index],
                ),
                i: index,
              );
            },
          ),
        );
      },
    );
  }
}

class CategoriesItmsMod extends GetView<ItemsControllerImp> {
  final CategoriesModel categoriesmodel;
  int i;
  CategoriesItmsMod({
    super.key,
    required this.categoriesmodel,
    required this.i,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.changeCat(i, categoriesmodel.categoriesId);
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder: (controller) => Container(
              padding: EdgeInsets.only(right: 10, left: 10, bottom: 10),

              decoration: controller.selectedcat == i
                  ? BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 3,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    )
                  : null,

              child: Text(
                "${categoriesmodel.categoriesName}",
                style: TextStyle(fontSize: 20, color: AppColor.color1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
