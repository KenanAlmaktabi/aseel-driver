import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../reusable-widgets/app_bar/custom_app_bar.dart';
import '../reusable-widgets/buttons/custom_elevated_button.dart';
import '../reusable-widgets/inputs/custom_text_field.dart';
import '../reusable-widgets/snackbar/snackbar_utils.dart';

class EditProfilePage extends StatelessWidget {
  EditProfilePage({super.key});

  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nameController = TextEditingController(text: controller.driver.value?.name);
    final emailController = TextEditingController(text: controller.driver.value?.email);
    final phoneController = TextEditingController(text: controller.driver.value?.phone);

    return Scaffold(
      appBar: const CustomAppBar(title: 'تعديل الملف الشخصي'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() {
              if (controller.driver.value == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return Column(
                children: [
                  CustomTextField(
                    label: 'الاسم',
                    controller: nameController,
                    prefixIcon: Icons.person,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: 'البريد الإلكتروني',
                    controller: emailController,
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: 'رقم الهاتف',
                    controller: phoneController,
                    prefixIcon: Icons.phone,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 32),
                  CustomElevatedButton(
                    buttonWidth: 170.w,
                    text: 'حفظ التغييرات',
                    onPressed: () async {
                      if (nameController.text.isEmpty ||
                          emailController.text.isEmpty ||
                          phoneController.text.isEmpty) {
                        SnackBarUtils.showError('خطأ', 'الرجاء ملء جميع الحقول');
                        return;
                      }

                      final success = await controller.updateProfile(
                        nameController.text,
                        emailController.text,
                        phoneController.text,
                      );

                      if (success) {
                        if (Get.isSnackbarOpen) {
                          Get.back();
                        }
                        Get.back();
                        controller.fetchDriverProfile();
                        Future.delayed(const Duration(milliseconds: 1500), () {
                          SnackBarUtils.showSuccess('نجاح', 'تم تحديث الملف الشخصي بنجاح');
                        });
                      } else {
                        SnackBarUtils.showError('خطأ', 'فشل في تحديث الملف الشخصي');
                      }
                    },
                    isLoading: controller.isUpdating.value,
                    theme: theme,
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}