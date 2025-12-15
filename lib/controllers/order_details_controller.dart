import 'package:aseel_driver/services/OrderService.dart';
import 'package:get/get.dart';
import '../models/order/split_order_details_model.dart';
import '../utils/error_handler.dart';

class OrderDetailsController extends GetxController {
  var splitOrderDetails = Rxn<SplitOrderDetails>();
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var splitId ;

  final OrderService _orderService = OrderService();

  OrderDetailsController({this.splitId});

  @override
  void onInit() {
    fetchSplitOrderDetails(splitId);
    super.onInit();
  }
  Future<void> fetchSplitOrderDetails(int splitId) async {
    try {
      isLoading(true);
      errorMessage('');
      var splitDetails = await _orderService.getSplitOrderDetails(splitId);

      if (splitDetails != null) {
        splitOrderDetails.value = splitDetails;
      } else {
        errorMessage('حدث خطأ في تحميل بيانات الطلب !');
      }
    }catch(error, stackTrace) {
      ErrorHandler.showError(error, stackTrace);
    } finally {
      isLoading(false);
    }
  }
}