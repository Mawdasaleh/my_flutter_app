import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/controller/favoriteview_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/view/widget/myfavorite/favoriteviewcard.dart';
import 'package:get/get.dart';

class Favorite extends StatelessWidget {
  const Favorite({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteviewController());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: GetBuilder<FavoriteviewController>(
          builder: ((controller) => ListView(
            children: [
              HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.data.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    return CustomListFavoriteItems(
                      itemsModel: controller.data[index],
                    );
                  },
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }
}
