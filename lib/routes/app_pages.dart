import 'package:get/get.dart';
import '../pages/TripDetailsPage.dart';
import '../pages/home_page.dart';
import '../pages/login_page.dart';


class AppPages {
  static final routes = [
    GetPage(name: '/login', page: () => LoginPage()),
    GetPage(
      name: '/home',
      page: () => MainLayout(),
    ),
    GetPage(
      name: '/trip-details/:id',
      page: () {
        final tripId = int.parse(Get.parameters['id']!);
        return TripDetailsPage(tripId: tripId);
      },
    ),
  ];
}