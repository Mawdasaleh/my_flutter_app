import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/items_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/imageasseet.dart';
import 'package:flutter_application_1/data/model/itemsmodel.dart';
import 'package:flutter_application_1/linkapi.dart';
import 'package:get/get.dart';

class Itemscard extends GetView<ItemsControllerImp> {
  const Itemscard({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsControllerImp>(
      builder: (controller) => HandlingDataView(
        statusRequest: controller.statusRequest,
        widget: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemCount: controller.data.length,
          itemBuilder: (context, index) {
            controller.isFavorite[controller.data[index]['items_id ']] =
                controller.data[index]['favorite'];
            // final category = controller.categoriess[index];//
            return Cards(
              itemsmodel: ItemsModel.fromJson(controller.data[index]),
            );
          },
        ),
      ),
    );
  }
}

class Cards extends GetView<ItemsControllerImp> {
  final ItemsModel itemsmodel;
  Cards({super.key, required this.itemsmodel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Get.toNamed(AppRoute.azp1);
        controller.goToproductdetails(itemsmodel);
      },
      child: Transform.scale(
        scale: 0.9,
        child: Stack(
          children: [
            Container(
              //width: 180,//
              // ضروري لتحديد عرض العنصر داخل ListView الأفقي
              padding: const EdgeInsets.all(10),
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
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GetBuilder<ItemsControllerImp>(
                      //
                      builder: (controller) => IconButton(
                        onPressed: () {
                          if (controller.isFavorite[itemsmodel.itemsId] ==
                              "1") {
                            controller.setFavorite(itemsmodel.itemsId, "0");
                            controller.removeFavorite(itemsmodel.itemsId!);
                          } else {
                            controller.setFavorite(itemsmodel.itemsId, "1");
                            controller.addFavorite(itemsmodel.itemsId!);
                          }
                        },
                        icon: Icon(
                          controller.isFavorite[itemsmodel.itemsId] == "1"
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ),

                  // صورة المنتج
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),

                      image: DecorationImage(
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        image: CachedNetworkImageProvider(
                          "${AppLink.imageitems}${itemsmodel.itemsImagge}",
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Align(
                    alignment: Alignment.topRight,
                    child: Icon(
                      Icons.add_shopping_cart,
                      color: AppColor.color5,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "${itemsmodel.itemsName}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // const SizedBox(height: 5),//

                  // Text(

                  //    "${itemsmodel.itemsDesc}",
                  //   style: const TextStyle(fontSize: 10, color: Colors.grey),
                  //   maxLines: 2,
                  //   overflow: TextOverflow.ellipsis,
                  //   textAlign: TextAlign.center,
                  // ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          "${itemsmodel.itemspricedisount} ر.س",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                          ),
                        ),

                        itemsmodel.itemsDiscount == '0'
                            ? Text("")
                            : Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: AppColor.lightprimaryColor,
                                ),
                                child: Text(
                                  "${itemsmodel.itemsDiscount}%",
                                  style: TextStyle(
                                    color: AppColor.primaryColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (itemsmodel.itemsDiscount != "0")
              Positioned(
                top: 4,
                left: 4,
                child: Image.asset(Imageasseet.sale, width: 50),
              ),
          ],
        ),
      ),
    );
  }
}
