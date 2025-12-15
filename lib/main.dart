import 'dart:ui';
import 'package:aseel_driver/routes/app_pages.dart';
import 'package:aseel_driver/services/connectivity_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'constants/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding.instance.addObserver(LifecycleObserver());
  runApp(const MyApp());
}

class LifecycleObserver extends WidgetsBindingObserver {
  @override
  void didHaveMemoryPressure() {
    if (Get.isSnackbarOpen) {
      Get.back();
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Driver App',
          theme: ThemeData(
            fontFamily: 'Nunito',
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primaryColor,
              background: AppColors.backgroundColor,
            ),
            useMaterial3: true,
            textTheme: TextTheme(
              bodyMedium: TextStyle(color: AppColors.textColor),
            ),
          ),
          locale: const Locale('ar'),
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],
          textDirection: TextDirection.rtl,
          initialRoute: '/login',
          getPages: AppPages.routes,
          debugShowCheckedModeBanner: false,
          initialBinding: BindingsBuilder(() {
            Get.put(ConnectivityService());
          }),
          builder: (context, child) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: child,
            );
          },
        );
      },
    );
  }
}