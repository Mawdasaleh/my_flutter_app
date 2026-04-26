import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';

import 'package:flutter_application_1/data/model/categorieesmodel.dart';
import 'package:flutter_application_1/linkapi.dart';
import 'package:get/get.dart';

class Categories extends GetView<HomeControllerImp> {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.7,
            ),
            itemCount: controller.categoriess!.length,
            itemBuilder: (context, index) {
              // final category = controller.categoriess[index];//
              return CategoriesMod(
                categoriesmodel: CategoriesModel.fromJson(
                  controller.categoriess![index],
                ),
                i: index,
              );
            },
          ),
        ],
      ),
    );
  }
}

class CategoriesMod extends GetView<HomeControllerImp> {
  final CategoriesModel categoriesmodel;
  int i;
  CategoriesMod({super.key, required this.categoriesmodel, required this.i});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.goToItems(
          controller.categoriess,
          i,
          categoriesmodel.categoriesId!,
        );
      },
      child: Transform.scale(
        scale: 0.8,
        child: Container(
          // height: 10,
          // width: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),

            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🧩 الأيقونة داخل دائرة ملونة
              Container(
                width: 150,
                height: 100,

                decoration: BoxDecoration(
                  image: DecorationImage(
                    alignment: Alignment.center,
                    image: NetworkImage(
                      //  alignment: Alignment.center,//
                      "${AppLink.imageCategories}${categoriesmodel.categoriesImage}",

                      //  fit: BoxFit.cover,//
                    ),
                  ),
                ),
                // child: ClipOval(
                //   child: Image.network(
                //     alignment: Alignment.center,
                //     "${AppLink.imageststatic}${categoriesmodel.categoriesImage}",

                //     fit: BoxFit.cover,
                //   ),
                // ),
              ),

              const SizedBox(height: 8),
              // 🏷️ اسم التصنيف
              Text(
                "${categoriesmodel.categoriesName}",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//CREATE OR REPLACE VIEW itemsview as 
 //SELECT items.* , categories.* FROM items
 //INNER JOIN categories ON categories.categories_id = items.items_cat