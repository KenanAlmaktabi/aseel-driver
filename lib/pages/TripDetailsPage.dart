import 'package:aseel_driver/constants/app_colors.dart';
import 'package:aseel_driver/controllers/order_controller.dart';
import 'package:aseel_driver/reusable-widgets/app_bar/custom_app_bar.dart';
import 'package:aseel_driver/reusable-widgets/details/build_info_row.dart';
import 'package:aseel_driver/reusable-widgets/error_message/error_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/TripDetailsController.dart';
import '../models/trip/trip_model.dart';
import '../reusable-widgets/buttons/custom_elevated_button.dart';
import 'OrderDetailsPage.dart';
import 'TripMapPage.dart';

class TripDetailsPage extends StatelessWidget {
  final int tripId;
  final TripDetailsController controller = Get.put(TripDetailsController());
  final OrderController orderController = Get.put(OrderController());

  TripDetailsPage({super.key, required this.tripId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    controller.fetchTripDetails(tripId);

    return Scaffold(
      appBar: CustomAppBar(title: 'تفاصيل الرحلة #${tripId}'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return ErrorMessage(message: controller.errorMessage.value);
        }

        final trip = controller.trip.value;
        if (trip == null || trip.orders == null || trip.orders!.isEmpty) {
          return const Center(
            child: Text(
              'لا توجد طلبات لهذه الرحلة',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'الطلبات (${trip.orders?.length})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  CustomElevatedButton(
                    buttonWidth: 130.w,
                    text: '  الخريطة',
                    icon: Icons.map,
                    onPressed: () {
                      Get.to(() => TripMapPage(tripId: tripId, orders: trip.orders!));
                    },
                    fontSize: 14,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...trip.orders!.map((order) => _buildOrderCard(order , theme)).toList(),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }


  Widget _buildOrderCard(TripOrder order , ThemeData theme) {
    return GestureDetector(
      onTap: () {
        if (order.splits.isNotEmpty) {
          Get.to(() => OrderDetailsPage(splitId: order.splits.first.splitId));
        }
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: AppColors.textColor.withOpacity(0.1),
          ),
        ),
        shadowColor: Colors.black26,
        margin: const EdgeInsets.only(bottom: 20),
        child: ClipPath(
          clipper: ShapeBorderClipper(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.grey.shade50,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildOrderHeader(order, theme),
                      if (order.splits.isNotEmpty && order.splits.first.statusId == 4)
                        Icon(Icons.check_circle, color: Colors.green, size: 20),
                    ],
                  ),
                  const SizedBox(height: 12),

                  BuildInfoRow(
                    label: 'المتجر :',
                    value: order.store.name,
                    icon:Icons.store ,
                  ),
                  const SizedBox(height: 4),
                  BuildInfoRow(
                    label: 'الموقع:',
                    value: "(${order.store.lat.toString()}, ${order.store.lng.toString()})",
                    icon: Icons.location_on,
                  ),
                  const Divider(height: 24, indent: 8, endIndent: 8, color: Colors.grey),
                  ...order.splits.map((split) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BuildInfoRow(
                            label: 'الحالة:',
                            value: _getStatusText(split.statusId),
                            icon: _getStatusIcon(split.statusId),
                          ),
                          BuildInfoRow(
                            label: 'مجزأ:',
                            value: split.isSplit ? 'نعم' : 'لا',
                            icon: split.isSplit ? Icons.scatter_plot_rounded : Icons.check,
                          ),
                          BuildInfoRow(
                            label: 'الحجم:',
                            value: '${split.totalVolume} وحدة',
                            icon: Icons.inventory,
                          ),
                          BuildInfoRow(
                            label: 'تاريخ الإنشاء:',
                            value: split.createdAt.toString(),
                            icon: Icons.calendar_today,
                          ),
                          if (split.statusId != 4)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: CustomElevatedButton(
                                buttonWidth: 180.w,
                                text: 'تم التوصيل ✅',
                                onPressed: () async {
                                  await orderController.updateStatus(split.splitId);
                                  await controller.fetchTripDetails(tripId);
                                },
                                fontSize: 14,
                              ),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getStatusText(int statusId) {
    switch (statusId) {
      case 1: return 'قيد الانتظار';
      case 2: return 'قيد التجهيز';
      case 3: return 'جاري التوصيل';
      case 4: return 'تم التوصيل';
      default: return 'غير معروف';
    }
  }

  IconData _getStatusIcon(int statusId) {
    switch (statusId) {
      case 1: return Icons.timer;
      case 2: return Icons.build;
      case 3: return Icons.directions_bike;
      case 4: return Icons.check_circle;
      default: return Icons.help;
    }
  }

  Widget _buildOrderHeader(TripOrder order, ThemeData theme) {
    bool isSplit = order.splits.first.isSplit;
    int? splitId = isSplit ? order.splits.first.splitId : null;
    print("is split $isSplit");

    return RichText(
      textAlign: TextAlign.right,
      text: TextSpan(
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.primaryColor,
        ),
        children: [
          if (isSplit)
            TextSpan(
              text: 'طلب جزئي',
              style: TextStyle(
                color: AppColors.thirdColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (isSplit && splitId != null)
            TextSpan(
              text: '#$splitId ',
              style: TextStyle(color: AppColors.thirdColor),
            ),
          if (isSplit)
            const TextSpan(text: 'من ', style: TextStyle(color: Colors.grey)),
          TextSpan(
            text: 'الطلب#${order.orderId}',
            style: TextStyle(
              color: isSplit
                  ? theme.colorScheme.primary
                  : AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
