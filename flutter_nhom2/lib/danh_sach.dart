import 'package:flutter/material.dart';

class ClassListScreen extends StatelessWidget {
  const ClassListScreen({super.key});

  final List<Map<String, dynamic>> _classList = const [
    {
      'title': 'Phân tích & Thiết kế HTTT - Nhóm LT1',
      'code': '2025–2026.1.TIN4501.001',
      'students': '45 học viên',
      'color': Color(0xFF1E88E5),
    },
    {
      'title': 'Lập trình Thiết bị Di động - Nhóm TN1',
      'code': '2025–2026.1.TIN4403.001',
      'students': '60 học viên',
      'color': Color(0xFF43A047),
    },
    {
      'title': 'Hệ quản trị CSDL Nâng cao - Nhóm 2',
      'code': '2025–2026.1.TIN4305.002',
      'students': '55 học viên',
      'color': Color(0xFFFFB300),
    },
    {
      'title': 'Học máy Cơ bản - Nhóm ML1',
      'code': '2025–2026.1.TIN4700.001',
      'students': '52 học viên',
      'color': Color(0xFFE53935),
    },
    {
      'title': 'Khóa luận Tốt nghiệp - Khóa 2021',
      'code': '2025–2026.1.TIN4999.001',
      'students': '15 học viên',
      'color': Color(0xFF8E24AA),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text('Quản Lý Lớp Học'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final item = _classList[index];
          return _buildClassItem(
            item['title'] as String,
            item['code'] as String,
            item['students'] as String,
            item['color'] as Color,
          );
        },
      ),
    );
  }

  Widget _buildClassItem(
    String title,
    String code,
    String students,
    Color accentColor,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(left: BorderSide(color: accentColor, width: 6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Icon(Icons.more_horiz, color: Colors.grey.shade500),
              ],
            ),
            const SizedBox(height: 8),

            Text(
              "Mã lớp: $code",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),

            const Divider(height: 24, thickness: 1),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  students,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const Icon(Icons.group_outlined, size: 18, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
