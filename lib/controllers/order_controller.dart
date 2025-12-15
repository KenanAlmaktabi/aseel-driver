import 'package:aseel_driver/config/driver_info.dart';
import 'package:aseel_driver/services/TripService.dart';
import 'package:get/get.dart';
import '../../models/order/order_model.dart';
import '../reusable-widgets/snackbar/snackbar_utils.dart';
import '../services/OrderService.dart';
import '../utils/error_handler.dart';

class OrderController extends GetxController {
  var orders = <Order>[].obs;
  var filteredOrders = <Order>[].obs;
  var selectedOrders = <String>[].obs;
  var isLoading = true.obs;
  var isLoadingUpdate = true.obs;
  var errorMessage = ''.obs;
  var status = false;
  var message = '';
  var updateOrderId = 0.obs;

  final OrderService _orderService = OrderService();
  final TripService _tripService = TripService();

  @override
  void onInit() {
    fetchOrders();
    super.onInit();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading(true);
      errorMessage('');
      var ordersList = await _orderService.getDeliveryOrders(DriverInfo.token);

      if (ordersList != null) {
        orders.assignAll(ordersList);
        filteredOrders.assignAll(ordersList);
      } else {
        errorMessage(_orderService.message);
      }
    } catch(error, stackTrace) {
    ErrorHandler.showError(error, stackTrace);
    }finally {
      isLoading(false);
    }
  }

  void filterOrders(String query) {
    if (query.isEmpty) {
      filteredOrders.value = orders;
    } else {
      filteredOrders.value = orders.where((order) =>
      order.storeName.toLowerCase().contains(query.toLowerCase()) ||
          order.regionName.toLowerCase().contains(query.toLowerCase())).toList();
    }
  }

  void selectOrder(String splitId) {
    if (!selectedOrders.contains(splitId)) {
      selectedOrders.add(splitId);
    }
  }

  void deselectOrder(String splitId) {
    selectedOrders.remove(splitId);
  }

  Future<void> createTrip() async {
    try {
      isLoading(true);
      bool isCreated = await _tripService.createTrip(selectedOrders);
      if (isCreated) {
        SnackBarUtils.showSuccess('تم بنجاح', 'تم إنشاء الرحلة بنجاح');
        selectedOrders.clear();
        await fetchOrders();
      }
    } catch (e) {
      SnackBarUtils.showError('خطأ', 'فشل في إنشاء الرحلة: $e');
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateStatus(var splitId) async {
    isLoadingUpdate(true);
    try {
      status = await _orderService.updateOrderStatus(splitId);
      message = _orderService.message;

      if (message is List) {
        String temp = '';
        for (var s in message as List) {
          temp += '$s\n';
        }
        message = temp;
      }

      if (status) {
        SnackBarUtils.showSuccess("تم التعديل بنجاح", message);
      } else {
       SnackBarUtils.showError("فشل التعديل ", message);
      }
    } on Exception catch (e) {
      SnackBarUtils.showError("حدث خطأ ما", "$message ${e.toString()}");
    } finally {
      isLoadingUpdate(false);
    }
  }
}