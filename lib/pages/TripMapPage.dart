import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../controllers/trip_map_controller.dart';
import '../models/trip/trip_model.dart';
import '../reusable-widgets/buttons/custom_elevated_button.dart';
import '../reusable-widgets/app_bar/custom_app_bar.dart';

class TripMapPage extends StatelessWidget {
  final int tripId;
  final List<TripOrder> orders;

  const TripMapPage({super.key, required this.tripId, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'خريطة الرحلة #$tripId'),
      body: GetBuilder<TripMapController>(
        init: TripMapController(tripId: tripId, orders: orders),
        builder: (controller) {
          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: controller.currentLocation.value ??
                      const LatLng(33.5132, 36.2768),
                  zoom: 12,
                ),
                markers: controller.markers,
                polylines: controller.polylines,
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                onMapCreated: (mapController) {
                  controller.mapController = mapController;
                  Future.delayed(Duration.zero, () => controller.update());
                },
              ),
              if (controller.isLoading.value)
                Container(
                  color: Colors.black54,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              Positioned(
                bottom: 20,
                right: 60,
                child: CustomElevatedButton(
                  buttonWidth: 180.w,
                  text: 'إظهار أقصر طريق',
                  onPressed: controller.calculateShortestRoute,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}