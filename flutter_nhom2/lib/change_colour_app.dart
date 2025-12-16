import 'dart:math';
import 'package:flutter/material.dart';

class DynamicBackgroundChanger extends StatefulWidget {
  // Đổi tên class
  const DynamicBackgroundChanger({super.key});
  @override
  State<DynamicBackgroundChanger> createState() =>
      _DynamicBackgroundChangerState();
}

class _DynamicBackgroundChangerState extends State<DynamicBackgroundChanger> {
  Color _currentBackgroundColor = Colors.indigo;
  final Map<Color, String> _colorMap = {
    Colors.indigo: "Chàm",
    Colors.deepOrange: "Cam Đậm",
    Colors.pink: "Hồng",
    Colors.green: "Xanh Lục",
    Colors.cyan: "Xanh Ngọc",
    Colors.amber: "Vàngg",
    Colors.brown: "Nâu",
  };

  List<Color> get _availableColors => _colorMap.keys.toList();

  String _getColorName(Color c) => _colorMap[c] ?? "Màu Ẩn Danh";

  void _changeRandomColor() {
    // Đổi tên hàm
    final random = Random();
    setState(() {
      Color newColor;
      do {
        newColor = _availableColors[random.nextInt(_availableColors.length)];
      } while (newColor == _currentBackgroundColor);
      _currentBackgroundColor = newColor;
    });
  }

  void _resetToDefaultColor() =>
      setState(() => _currentBackgroundColor = Colors.indigo);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _currentBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Chương Trình Thay Đổi Màu Nền",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Text(
                "MÀU NỀN HIỆN TẠI",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              _getColorName(_currentBackgroundColor).toUpperCase(),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    blurRadius: 4,
                    offset: Offset(1, 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton(
                  Icons.shuffle,
                  "NGẪU NHIÊN",
                  Colors.pinkAccent,
                  _changeRandomColor,
                ),
                const SizedBox(width: 20),
                _buildActionButton(
                  Icons.settings_backup_restore,
                  "KHÔI PHỤC",
                  Colors.blueGrey,
                  _resetToDefaultColor,
                ), // Đổi icon
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String text,
    Color color,
    VoidCallback onTap,
  ) => OutlinedButton.icon(
    // Dùng OutlinedButton
    onPressed: onTap,
    icon: Icon(icon, color: Colors.white),
    label: Text(text, style: const TextStyle(color: Colors.white)),
    style: OutlinedButton.styleFrom(
      backgroundColor: color.withOpacity(0.8), // Thêm độ trong suốt
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      side: const BorderSide(color: Colors.white, width: 2), // Thêm border
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  );
}
