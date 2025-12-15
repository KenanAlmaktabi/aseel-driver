import 'package:aseel_driver/constants/app_colors.dart';
import 'package:aseel_driver/reusable-widgets/error_message/error_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/trip_controller.dart';
import '../reusable-widgets/app_bar/custom_app_bar.dart';
import 'TripDetailsPage.dart';

class TripsPage extends StatelessWidget {
  const TripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TripController controller = Get.put(TripController());

    return Scaffold(
      appBar: CustomAppBar(title: "الرحلات"),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return ErrorMessage(message: controller.errorMessage.value);
        }

        if (controller.trips.isEmpty) {
          return const Center(child: Text('لا توجد رحلات متوفرة'));
        }

        return ListView.builder(
          itemCount: controller.trips.length,
          itemBuilder: (context, index) {
            final trip = controller.trips[index];
            return InkWell(
              onTap: () {
                Get.to(() => TripDetailsPage(tripId: trip.id!));
              },
              child: Card(
                color: AppColors.backColor,
                margin: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الرحلة #${trip.id}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('تاريخ البداية: ${trip.startedAt}'),
                      Text(
                        'تاريخ الانتهاء: ${trip.endedAt ?? 'In Progress'}',
                        style: TextStyle(
                          color: trip.endedAt == null ? AppColors.primaryColor : Colors.green,
                        ),
                      ),
                      Text('عدد الطلبات: ${trip.splitOrdersCount ?? 'N/A'}')
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.fetchTrips(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}