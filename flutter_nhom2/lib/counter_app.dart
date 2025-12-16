import 'package:flutter/material.dart';

class CountingApplication extends StatelessWidget {
  const CountingApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: CounterScreen());
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _countValue = 0;

  Color _getStatusColor(int value) {
    if (value > 0) return Colors.green.shade700;
    if (value < 0) return Colors.red.shade700;
    return Colors.blueGrey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Bộ Đếm Cơ Bản"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Giá trị đếm:",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey,
                ),
              ),

              const SizedBox(height: 20),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 100, // Tăng kích thước
                  fontWeight: FontWeight.w900, // Tăng độ đậm
                  color: _getStatusColor(_countValue),
                ),
                child: Text('$_countValue'),
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _actionButton(
                    "Giảm",
                    Colors.deepOrange,
                    Icons.do_not_disturb_on,
                    () => _updateCount(-1),
                  ),
                  const SizedBox(width: 12),
                  _actionButton(
                    "Đặt Lại",
                    Colors.teal,
                    Icons.restart_alt,
                    () => _updateCount(0, reset: true),
                  ),
                  const SizedBox(width: 12),
                  _actionButton(
                    "Tăng",
                    Colors.lightGreen,
                    Icons.add_circle_sharp,
                    () => _updateCount(1),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateCount(int change, {bool reset = false}) {
    setState(() {
      if (reset) {
        _countValue = 0;
      } else {
        _countValue += change;
      }
    });
  }

  Widget _actionButton(
    String label,
    Color color,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 6,
      ),
      icon: Icon(icon, color: Colors.white, size: 24),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 17,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ), // Tăng kích thước chữ
    );
  }
}
