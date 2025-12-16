import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter_nhom2/form_dang_nhap.dart';
import 'package:flutter_nhom2/my_home_place.dart';
import 'package:flutter_nhom2/danh_sach.dart';
import 'package:flutter_nhom2/man_hinh_di_dong.dart';
import 'package:flutter_nhom2/change_colour_app.dart';
import 'package:flutter_nhom2/counter_app.dart';
import 'package:flutter_nhom2/form_chi_so_bmi.dart';
import 'package:flutter_nhom2/form_gui_phan_hoi.dart';
import 'package:flutter_nhom2/form_dang_ky.dart';
import 'package:flutter_nhom2/logn_profile.dart';
import 'package:flutter_nhom2/my_product.dart';
import 'package:flutter_nhom2/news_main.dart';

import 'counter_app.dart' show CountingApplication;
import 'form_chi_so_bmi.dart' show BMICalculatorForm;
import 'form_gui_phan_hoi.dart' show FeedbackSubmissionForm;
import 'form_dang_ky.dart' show AccountRegistrationForm;
import 'logn_profile.dart' show ApiLoginAndProfile;
import 'change_colour_app.dart' show DynamicBackgroundChanger;
import 'danh_sach.dart' show ClassListScreen;
import 'form_dang_nhap.dart' show SimpleLoginForm;
import 'my_product.dart' show ProductListingScreen;

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  final String githubUrl = '';

  Future<void> _openGitHub() async {
    final uri = Uri.parse(githubUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Không mở được $githubUrl');
    }
  }

  static final List<Map<String, dynamic>> menuItems = [
    {
      'title': 'Bài 1: Đánh giá Địa điểm',
      'icon': Icons.star,
      'page': const MyHomePlace(),
    },
    {
      'title': 'Bài 2: Danh sách Lớp học',
      'icon': Icons.menu,
      'page': const ClassListScreen(),
    },
    {
      'title': 'Bài 3: Danh sách Địa danh',
      'icon': Icons.place,
      'page': const Manhinhdidong(),
    },
    {
      'title': 'Bài 4: Ứng dụng Đổi màu',
      'icon': Icons.palette,
      'page': const DynamicBackgroundChanger(),
    },
    {
      'title': 'Bài 5: Ứng dụng Đếm số',
      'icon': Icons.exposure,
      'page': const CountingApplication(),
    },
    {
      'title': 'Bài 6: Form Đăng ký',
      'icon': Icons.app_registration,
      'page': const AccountRegistrationForm(),
    },
    {
      'title': 'Bài 7: Form Đăng nhập',
      'icon': Icons.login,
      'page': const SimpleLoginForm(),
    },
    {
      'title': 'Bài 8: Tính chỉ số BMI',
      'icon': Icons.calculate,
      'page': const BMICalculatorForm(),
    },
    {
      'title': 'Bài 9: Gửi Phản hồi',
      'icon': Icons.feedback,
      'page': const FeedbackSubmissionForm(),
    },
    {
      'title': 'Bài 10: Danh sách Sản phẩm',
      'icon': Icons.sell,
      'page': const ProductListingScreen(),
    },
    {
      'title': 'Bài 11: Tin tức (API)',
      'icon': Icons.newspaper,
      'page': const NewsApp(),
    },
    {
      'title': 'Bài 12: Đăng nhập & Profile',
      'icon': Icons.lock_open,
      'page': const ApiLoginAndProfile(),
    },
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.grey.shade100,
    appBar: AppBar(
      title: const Text(
        'Danh sách bài tập Flutter',
        style: TextStyle(color: Colors.white),
      ),
      centerTitle: true,
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
    ),

    body: GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 3.5,
      ),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];
        return _buildGridItem(
          context,
          item['icon'] as IconData,
          item['title'] as String,
          item['page'] as Widget,
        );
      },
    ),

    floatingActionButton: FloatingActionButton.extended(
      onPressed: _openGitHub,
      label: const Text('Mã nguồn GitHub'),
      icon: const Icon(Icons.code),
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
  );

  Widget _buildGridItem(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) => Card(
    elevation: 1.5,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.grey.shade300, width: 0.5),
    ),
    child: InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.red.shade600, size: 40.0),
            const SizedBox(width: 10),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.split(':')[1].trim(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.0,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),

                  Text(
                    'BT ${title.split(':')[0].split(' ')[1]}',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
