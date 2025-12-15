import 'package:aseel_driver/controllers/order_details_controller.dart';
import 'package:aseel_driver/reusable-widgets/app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../config/server_config.dart';
import '../constants/app_colors.dart';
import '../models/order/split_order_details_model.dart';
import '../reusable-widgets/details/build_info_row.dart';
import '../utils/helpers_func.dart';

class OrderDetailsPage extends StatelessWidget {
  final int splitId;

  const OrderDetailsPage({super.key, required this.splitId});

  @override
  Widget build(BuildContext context) {
    final OrderDetailsController controller = Get.put(OrderDetailsController(splitId: splitId));

    return Scaffold(
      appBar: CustomAppBar(title: 'تفاصيل الطلب #$splitId'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text('حدث خطأ: ${controller.errorMessage.value}'));
        }

        if (controller.splitOrderDetails.value == null) {
          return const Center(child: Text('لا يوجد بيانات متاحة'));
        }

        final orderDetails = controller.splitOrderDetails.value!;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('ملخص الطلب'),
              BuildInfoRow(label: 'حالة الطلب:', value: orderDetails.status.nameAr),
              BuildInfoRow(label: 'السعر الإجمالي:', value: formatSyriaCurrency(orderDetails.order.totalPrice),),
              if (orderDetails.order.couponId != null)
                BuildInfoRow(label: 'كوبون:',value: '- ${orderDetails.order.totalPrice - orderDetails.order.finalTotal}'),
              BuildInfoRow(label: 'السعر النهائي:', value:formatSyriaCurrency(orderDetails.order.finalTotal),),
              if (orderDetails.order.note != null)
                BuildInfoRow(label: 'ملاحظات:', value: orderDetails.order.note!),
              const SizedBox(height: 24),
              _buildSectionTitle('عناصر الطلب (${orderDetails.splitOrderItems.length})'),
              ...orderDetails.splitOrderItems.map((item) => _buildOrderItemCard(item)).toList(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.thirdColor
        ),
      ),
    );
  }

  Widget _buildOrderItemCard(SplitOrderItem item) {
    return Card(
      color: AppColors.backColor,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.orderItem.productImage != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: '${ServerConfig.imageURL}/${item.orderItem.productImage!}',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const SizedBox(
                        width: 60,
                        height: 60,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.orderItem.productName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('الكمية: ${item.orderItem.quantity} صندوق'),
                      item.orderItem.offer !=null ?Text('نوع العرض: ${item.orderItem.offerType}'):SizedBox.shrink(),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (item.orderItem.variantAttributes != null && item.orderItem.variantAttributes!.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'الخصائص:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...item.orderItem.variantAttributes!.entries.map((entry) =>
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text('${entry.key}: ${entry.value}',),
                      )
                  ).toList(),
                ],
              ),
          ],
        ),
      ),
    );
  }
}