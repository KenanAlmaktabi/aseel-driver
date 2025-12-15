import 'package:aseel_driver/constants/app_colors.dart';
import 'package:aseel_driver/reusable-widgets/details/build_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../models/order/order_model.dart';
import '../../utils/helpers_func.dart';

class OrderCard extends StatelessWidget {
  final Order order;
  final bool isForced;
  final bool isSelected;
  final Function(bool)? onSelect;
  final Widget header;

  const OrderCard({
    super.key,
    required this.order,
    required this.isForced,
    this.isSelected = false,
    this.onSelect,
    required this.header,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: isSelected ? AppColors.backColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (onSelect != null)
                  Checkbox(
                    value: isSelected,
                    onChanged: (value) => onSelect!(value ?? false),
                  ),
                Expanded(
                  child: header,
                ),
                if (isForced)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'توصيل إجباري',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            BuildInfoRow(label: 'المتجر: ',value: order.storeName),
            BuildInfoRow(label:'المنطقة: ',value: order.regionName),
            BuildInfoRow(label:'السعر الكلي: ',value:formatSyriaCurrency(order.totalPrice), ),
            BuildInfoRow(label:'الحجم: ',value: '${order.volume}'),
            BuildInfoRow(label:'وقت الطلب: ',value: order.orderedAt),
          ],
        ),
      ),
    );
  }
}