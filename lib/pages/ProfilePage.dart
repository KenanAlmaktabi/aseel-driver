import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../constants/app_colors.dart';
import '../reusable-widgets/app_bar/custom_app_bar.dart';
import '../reusable-widgets/buttons/custom_elevated_button.dart';
import 'edit_password_page.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const CustomAppBar(title: 'الملف الشخصي'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final driver = controller.driver.value;
        if (driver == null) {
          return Center(
            child: Text(
              'فشل في تحميل الملف الشخصي',
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.red),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 35),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              _buildInfoCard(
                context,
                title: 'المعلومات الشخصية',
                items: [
                  _buildProfileItem(Icons.person, 'الاسم', driver.name),
                  _buildProfileItem(Icons.email, 'البريد الإلكتروني', driver.email),
                  _buildProfileItem(Icons.phone, 'رقم الهاتف', driver.phone),
                ],
              ),
              const SizedBox(height: 16),
              _buildInfoCard(
                context,
                title: 'معلومات السيارة',
                items: [
                  _buildProfileItem(Icons.directions_car, 'نوع السيارة', driver.car!.name),
                  _buildProfileItem(Icons.local_parking, 'رخصة السيارة', driver.car!.licensePlate),
                  _buildProfileItem(Icons.balance, 'السعة الوزنية', '${driver.car!.weightCapacity} كجم'),
                  _buildProfileItem(Icons.inventory, 'السعة الحجمية', '${driver.car!.volumeCapacity} م³'),
                ],
              ),
              SizedBox(height: 10.h),
              Center(
                child: CustomElevatedButton(
                  text: 'تعديل الملف الشخصي',
                  buttonWidth: 200.w,
                  onPressed: () => Get.to(() => EditProfilePage()),
                  theme: theme,
                ),
              ),
               SizedBox(height: 10.h),
              Center(
                child: CustomElevatedButton(
                  text: 'تغيير كلمة المرور',
                  buttonWidth: 180.w,
                  onPressed: () => Get.to(() => EditPasswordPage()),
                  theme: theme,
                ),
              ),
          ]),
        );
      }),
    );
  }

  Widget _buildInfoCard(BuildContext context, {required String title, required List<Widget> items}) {
    return Card(
      color: AppColors.backColor,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.thirdColor,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            ...items,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textColor.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
