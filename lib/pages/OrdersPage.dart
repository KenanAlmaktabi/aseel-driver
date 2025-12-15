import 'package:aseel_driver/constants/app_colors.dart';
import 'package:aseel_driver/reusable-widgets/app_bar/custom_app_bar.dart';
import 'package:aseel_driver/reusable-widgets/buttons/custom_elevated_button.dart';
import 'package:aseel_driver/reusable-widgets/error_message/error_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../reusable-widgets/inputs/custom_search_field.dart';
import '../../reusable-widgets/lists/order_card.dart';
import '../models/order/order_model.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderController controller = Get.put(OrderController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(title: 'طلبات التوصيل'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomSearchField(onChanged: controller.filterOrders),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.errorMessage.value.isNotEmpty) {
                  return ErrorMessage(message: controller.errorMessage.value);
                }

                if (controller.filteredOrders.isEmpty) {
                  return const Center(child: Text('لا توجد طلبات متوفرة'));
                }

                return ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.filteredOrders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final order = controller.filteredOrders[index];

                    if (order.isForced && !controller.selectedOrders.contains(order.splitId)) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        controller.selectOrder(order.splitId);
                      });
                    }

                    return Obx(() {
                      return OrderCard(
                        order: order,
                        isSelected: controller.selectedOrders.contains(order.splitId),
                        onSelect: (selected) {
                          selected
                              ? controller.selectOrder(order.splitId)
                              : controller.deselectOrder(order.splitId);
                        },
                        isForced: order.isForced,
                        header: _buildOrderHeader(order, theme),
                      );
                    });
                  },
                );
              }),
            ),
            Obx(() {
              if (controller.selectedOrders.isNotEmpty) {
                return CustomElevatedButton(
                  buttonWidth: 160.w,
                  onPressed: controller.createTrip,
                  text: 'إنشاء رحلة (${controller.selectedOrders.length})',
                  theme: theme,
                );
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.fetchOrders,
        child: const Icon(Icons.refresh),
      ),
    );
  }
  Widget _buildOrderHeader(Order order, ThemeData theme) {
    return RichText(
      textAlign: TextAlign.right,
      text: TextSpan(
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.primaryColor,
        ),
        children: [
          if (order.isSpilt)
            TextSpan(
              text: 'طلب جزئي',
              style: TextStyle(
                color: AppColors.thirdColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (order.isSpilt)
            TextSpan(
              text: '#${order.splitId} ',
              style: TextStyle(color: AppColors.thirdColor),
            ),
          if (order.isSpilt)
            const TextSpan(text: 'من ', style: TextStyle(color: Colors.grey)),
          TextSpan(
            text: 'الطلب#${order.id}',
            style: TextStyle(
              color: order.isSpilt
                  ? theme.colorScheme.primary
                  : AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}