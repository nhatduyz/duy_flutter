import 'package:flutter/material.dart';
import 'dart:math' as math;

class BMICalculatorForm extends StatefulWidget {
  const BMICalculatorForm({super.key});
  @override
  State<BMICalculatorForm> createState() => _BMICalculatorFormState();
}

class _BMICalculatorFormState extends State<BMICalculatorForm> {
  final _validationKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  double? _calculatedBMI;
  String _healthStatus = "";

  static const double _underweightThreshold = 18.5;
  static const double _normalThreshold = 25.0;
  static const double _overweightThreshold = 30.0;

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        "Công cụ Tính BMI",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    body: Form(
      key: _validationKey,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildDataField(
            _heightController,
            "Chiều cao (mét)",
            Icons.accessibility_new,
          ),
          const SizedBox(height: 18),
          _buildDataField(
            _weightController,
            "Cân nặng (kilogam)",
            Icons.fitness_center,
          ),
          const SizedBox(height: 24),
          _buildCalculateButton(),
          const SizedBox(height: 30),
          if (_calculatedBMI != null) _buildResultDisplay(),
        ],
      ),
    ),
  );

  Widget _buildDataField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) => TextFormField(
    controller: controller,
    keyboardType: TextInputType.numberWithOptions(decimal: true),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.teal),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    validator: (value) {
      final parsedValue = double.tryParse(value ?? '');
      if (parsedValue == null || parsedValue <= 0) {
        return "Vui lòng nhập một giá trị dương hợp lệ";
      }
      return null;
    },
  );

  Widget _buildCalculateButton() => Center(
    child: ElevatedButton.icon(
      onPressed: () {
        if (_validationKey.currentState!.validate()) _performCalculation();
      },
      icon: const Icon(Icons.calculate_outlined, color: Colors.white),
      label: const Text(
        "TÍNH TOÁN",
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
      ),
    ),
  );

  Widget _buildResultDisplay() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.teal.shade50,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.teal.shade200),
    ),
    child: Column(
      children: [
        Text(
          "Chỉ số BMI của bạn:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.teal.shade800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _calculatedBMI.toString(),
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: _getBMIColor(_calculatedBMI!),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Phân loại sức khỏe: $_healthStatus",
          style: const TextStyle(fontSize: 16),
        ),
      ],
    ),
  );

  Color _getBMIColor(double bmi) {
    if (bmi < _underweightThreshold) return Colors.blue;
    if (bmi < _normalThreshold) return Colors.green;
    if (bmi < _overweightThreshold) return Colors.orange;
    return Colors.red;
  }

  void _performCalculation() {
    final height = double.parse(_heightController.text);
    final weight = double.parse(_weightController.text);

    final bmi = weight / math.pow(height, 2);

    setState(() {
      _calculatedBMI = double.parse(bmi.toStringAsFixed(2));
      _healthStatus = _categorizeBMI(bmi);
    });
  }

  String _categorizeBMI(double bmi) {
    if (bmi < _underweightThreshold) {
      return "Thiếu cân (Underweight)";
    } else if (bmi < _normalThreshold) {
      return "Bình thường (Normal)";
    } else if (bmi < _overweightThreshold) {
      return "Thừa cân (Overweight)";
    } else {
      return "Béo phì (Obese)";
    }
  }
}
