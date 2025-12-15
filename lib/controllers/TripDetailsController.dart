import 'package:get/get.dart';
import 'package:aseel_driver/services/TripService.dart';
import '../models/trip/trip_model.dart';
import '../utils/error_handler.dart';

class TripDetailsController extends GetxController {
  var trip = Rxn<Trip>();
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  final TripService _tripService = TripService();

  Future<void> fetchTripDetails(int tripId) async {
    try {
      isLoading(true);
      errorMessage('');
      var tripDetails = await _tripService.getTripDetails(tripId);

      if (tripDetails != null) {
        trip.value = tripDetails;
      } else {
        errorMessage('حدث خطأ في تحميل بيانات الرحلة!');
      }
    }catch(error, stackTrace) {
      ErrorHandler.showError(error, stackTrace);
    } finally {
      isLoading(false);
    }
  }
}