import 'package:flutter/material.dart';

import 'package:flutter_nhom2/logn_profile.dart';

class UserProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  const UserProfileScreen({super.key, required this.userData});

  String get _fullName =>
      '${userData['firstName'] ?? ''} ${userData['lastName'] ?? ''}'.trim();

  String get _avatarUrl =>
      userData['image'] ??
      'https://cdn-icons-png.flaticon.com/512/149/149071.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Hồ Sơ Cá Nhân'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [const SizedBox(width: 8)],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.deepPurple.shade50,
                    backgroundImage: NetworkImage(_avatarUrl),
                  ),
                  const SizedBox(height: 16),

                  // 🧾 Họ tên
                  Text(
                    _fullName.isEmpty ? 'Người dùng' : _fullName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 6),

                  // 📧 Email
                  Text(
                    userData['email'] ?? 'Không có email',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _buildInfoSection(context),

            const SizedBox(height: 40),

            _buildLogoutButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _infoRow(
            Icons.person_outline,
            "Tên đăng nhập",
            userData['username'] ?? 'Không có',
          ),
          Divider(
            height: 1,
            color: Colors.grey.shade200,
            indent: 20,
            endIndent: 20,
          ),
          _infoRow(
            Icons.male,
            "Giới tính",
            (userData['gender'] ?? 'Không rõ').toUpperCase(),
          ),
          Divider(
            height: 1,
            color: Colors.grey.shade200,
            indent: 20,
            endIndent: 20,
          ),
          _infoRow(
            Icons.alternate_email,
            "Email",
            userData['email'] ?? 'Không có',
          ),
          Divider(
            height: 1,
            color: Colors.grey.shade200,
            indent: 20,
            endIndent: 20,
          ),
          _infoRow(
            Icons.badge_outlined,
            "Họ tên đầy đủ",
            _fullName.isEmpty ? 'Chưa cập nhật' : _fullName,
          ),
        ],
      ),
    );
  }

  // 🧩 Widget nhỏ để hiển thị từng dòng thông tin
  Widget _infoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 20), // Đổi màu icon
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ), // In đậm giá trị
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔘 Widget nút đăng xuất
  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          // Điều hướng về màn hình đăng nhập (AuthenticationScreen)
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const ApiLoginAndProfile(),
            ), // Giữ tên cũ nếu không muốn đổi tên file
            (route) => false,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Bạn đã đăng xuất thành công!'),
              backgroundColor: Colors.green,
            ),
          );
        },
        icon: const Icon(Icons.logout_rounded),
        label: const Text(
          'ĐĂNG XUẤT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ), // Tăng kích thước nút
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
