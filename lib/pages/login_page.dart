import 'package:aseel_driver/reusable-widgets/buttons/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../reusable-widgets/inputs/custom_text_field.dart';

class LoginPage extends StatelessWidget {
  final AuthController _authController = Get.put(AuthController());

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 80.h),
            Image.asset("assets/images/truck2.gif", height: 100.h, width: 100.w),
            SizedBox(height: 10.h),
            Text("Aseel Driver", style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Colors.white)),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(top: 30.h),
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40.h),
                        Text("مرحباً بعودتك", style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold)),
                        Text("قم بتسجيل الدخول للمتابعة", style: TextStyle(fontSize: 16.sp, color: Colors.grey)),
                        SizedBox(height: 32.h),
                        CustomTextField(
                          label: "البريد الإلكتروني",
                          controller: _emailController,
                          prefixIcon: Icons.email,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "البريد الإلكتروني مطلوب !!";
                            } else if (!value.contains('@') || !value.contains('.')) {
                              return 'البريد الإلكتروني يجب أن يحتوي على الرمز @ و .';
                            }
                            return null;
                          },
                          onChangeText: (value){
                            _authController.email = value;
                          },
                        ),
                        SizedBox(height: 16.h),
                        Obx(() => CustomTextField(
                          label: "كلمة المرور",
                          controller: _passwordController,
                          prefixIcon: Icons.lock,
                          isPassword: true,
                          obscureText: _authController.isObscureFirst.value,
                          onToggleObscure: () {
                            _authController.toggleFirstPass(_authController.isObscureFirst.value);
                          },
                          validator: (value) {
                            if (value!.isEmpty) return "كلمة المرور مطلوبة !!";
                            if (value.length < 8) return "كلمة المرور يجب أن تكون على الأقل 8 أحرف";
                            return null;
                          },
                          onChangeText: (value){
                            _authController.password = value;
                          },
                        )),
                        SizedBox(height: 16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            TextButton(
                              onPressed: () => {},
                              child: Text("هل نسيت كلمة المرور ؟", style: TextStyle(color: AppColors.thirdColor)),
                            )
                          ],
                        ),
                        SizedBox(height: 32.h),
                        Obx(() => CustomElevatedButton(
                          buttonWidth: 180.w,
                            text: 'تسجيل الدخول ',
                            onPressed: ()async{
                              if (_formKey.currentState!.validate()) {
                                await _authController.login();
                                _authController.loginStatus ? Get.toNamed('/home'):null;
                              }
                            },
                          isLoading: _authController.isLoading.value,
                        )
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}