import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/cart_controller.dart';
import 'package:flutter_application_1/controller/productdetails_controller.dart';
import 'package:flutter_application_1/core/class/handlngdataview.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/core/constant/routes.dart';
import 'package:flutter_application_1/linkapi.dart';

import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  final controller = Get.find<ProductDetailsControllerImp>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        //elevation: 0,//
        title: const Text(
          'تفاصيل المنتج',
          style: TextStyle(color: AppColor.color5),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.share_outlined,
              color: AppColor.primaryColor,
            ),
            tooltip: 'مشاركة',
          ),
        ],
      ),
      body: GetBuilder<ProductDetailsControllerImp>(
        builder: (controller) =>
            //HandlingDataView(
            //statusRequest: controller.statusRequest,
            // widget:
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: ListView(
                  children: [
                    _buildImageCard(context),
                    const SizedBox(height: 16),
                    _buildTitleAndPrice(context),
                    const SizedBox(height: 12),
                    _buildDescription(context),
                    const Spacer(),
                    _buildActionBar(context),
                  ],
                ),
              ),
            ),
      ),
      //),
    );
  }

  Widget _buildImageCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: CachedNetworkImage(
              fit: BoxFit.cover,
              imageUrl:
                  "${AppLink.imageitems}${controller.itemsModel.itemsImagge}",
            ),
          ),
          if (controller.itemsModel.itemsDiscount! != '0')
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '-${controller.itemsModel.itemsDiscount!}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTitleAndPrice(BuildContext context) {
    final priceStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    );

    final oldPriceStyle = TextStyle(
      fontSize: 14,
      decoration: TextDecoration.lineThrough,
      color: Colors.grey.shade600,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.itemsModel.itemsNameAr!,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              // Row(
              //   children: [
              //   السعر قببلل التخخص//
              //    Text(
              //   '${controller.itemsModel.itemsPrice!} ر.س',
              //   style: oldPriceStyle,
              //  ),

              //   const SizedBox(width: 10),
              // if (controller.itemsModel.itemsDiscount! != '0')
              //   Text(
              //  '${controller.itemsModel.itemspricedisount!} ر.س',
              //  // style: oldPriceStyle,
              //  ),
              //],
              // ),
            ],
          ),
        ),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border),
            tooltip: 'إضافة للمفضلة',
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'وصف المنتج',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            controller.itemsModel.itemsDescAr!,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade800,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  controller.remove();
                },
                icon: const Icon(Icons.remove),
              ),

              GetBuilder<CartController>(
                // init: Get.find<CartController>(),
                builder: (cartController) {
                  final item = cartController.data.firstWhereOrNull(
                    (e) => e.itemsId == controller.itemsModel.itemsId,
                  );

                  final count = item == null ? 0 : int.parse(item.countitems!);

                  return Text("$count");
                },
              ),

              IconButton(
                onPressed: () {
                  controller.add();
                },
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Get.toNamed(AppRoute.cartview);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_bag_outlined),
                  onPressed: () {},
                ),
                SizedBox(width: 8),
                GetBuilder<CartController>(
                  // init: Get.find<CartController>(),
                  builder: (cartController) {
                    return Text(
                      'الذهاب إلى السلة - ${cartController.priceorders} ر.س',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
