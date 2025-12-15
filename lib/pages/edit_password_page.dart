import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../reusable-widgets/app_bar/custom_app_bar.dart';
import '../reusable-widgets/buttons/custom_elevated_button.dart';
import '../reusable-widgets/inputs/custom_text_field.dart';
import '../reusable-widgets/snackbar/snackbar_utils.dart';

class EditPasswordPage extends StatelessWidget {
  EditPasswordPage({super.key});

  final ProfileController controller = Get.find();
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var obscureOldPassword = true.obs;
  var obscureNewPassword = true.obs;
  var obscureConfirmPassword = true.obs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const CustomAppBar(title: 'تغيير كلمة المرور'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Obx(() => CustomTextField(
                label: 'كلمة المرور الحالية',
                controller: oldPasswordController,
                prefixIcon: Icons.lock,
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
                obscureText: obscureOldPassword.value,
                onToggleObscure: () =>
                    obscureOldPassword.toggle(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال كلمة المرور الحالية';
                  }
                  if (value.length < 8) return "كلمة المرور يجب أن تكون على الأقل 8 أحرف";
                  return null;
                },
              )),
              const SizedBox(height: 16),
              Obx(() => CustomTextField(
                label: 'كلمة المرور الجديدة',
                controller: newPasswordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
                obscureText: obscureNewPassword.value,
                onToggleObscure: () =>
                    obscureNewPassword.toggle(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال كلمة المرور الجديدة';
                  }

                  if (value.length < 8) {
                    return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
                  }
                  return null;
                },
              )),
              const SizedBox(height: 16),
              Obx(() => CustomTextField(
                label: 'تأكيد كلمة المرور الجديدة',
                controller: confirmPasswordController,
                prefixIcon: Icons.lock_reset,
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
                obscureText: obscureConfirmPassword.value,
                onToggleObscure: () =>
                    obscureConfirmPassword.toggle(),
                validator: (value) {
                  if (value != newPasswordController.text) {
                    return 'كلمات المرور غير متطابقة';
                  }
                  return null;
                },
              )),
              const SizedBox(height: 32),
              Obx(() => CustomElevatedButton(
                buttonWidth: 200.w,
                text: 'تغيير كلمة المرور',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final success = await controller.updatePassword(
                      oldPasswordController.text,
                      newPasswordController.text,
                    );

                    if (success) {
                      if (Get.isSnackbarOpen) {
                        Get.back();
                      }
                      Future.delayed(const Duration(milliseconds: 1500), () {
                        SnackBarUtils.showSuccess('نجاح', 'تم تحديث كلمة المرور بنجاح');
                      });
                    } else {
                      SnackBarUtils.showError(
                          'خطأ', 'فشل في تغيير كلمة المرور');
                    }
                  }
                },
                isLoading: controller.isUpdatingPassword.value,
                theme: theme,
              )),
            ],
          ),
        ),
      ),
    );
  }
}