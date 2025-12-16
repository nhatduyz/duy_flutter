import 'package:flutter/material.dart';

class FeedbackSubmissionForm extends StatefulWidget {
  // Đổi tên class
  const FeedbackSubmissionForm({super.key});
  @override
  State<FeedbackSubmissionForm> createState() => _FeedbackSubmissionFormState();
}

class _FeedbackSubmissionFormState extends State<FeedbackSubmissionForm> {
  final _formGlobalKey = GlobalKey<FormState>(); // Đổi tên GlobalKey
  final _nameController = TextEditingController(); // Đổi tên controller
  final _emailController = TextEditingController(); // Thêm controller email
  final _contentController = TextEditingController(); // Đổi tên controller
  int _selectedRating = 5; // Đổi tên biến

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        "Biểu mẫu Góp ý",
        style: TextStyle(color: Colors.white),
      ), // Đổi tiêu đề
      backgroundColor: Colors.blueGrey, // Đổi màu AppBar
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    body: Form(
      key: _formGlobalKey,
      child: ListView(
        padding: const EdgeInsets.all(20), // Tăng padding
        children: [
          _buildInputField(
            _nameController,
            "Họ tên người gửi",
            Icons.person_outline,
          ), // Đổi icon
          const SizedBox(height: 16),
          _buildInputField(
            _emailController,
            "Email (Tùy chọn)",
            Icons.alternate_email,
            isRequired: false,
          ), // Thêm trường Email
          const SizedBox(height: 16),
          _buildRatingDropdown(),
          const SizedBox(height: 16),
          _buildInputField(
            _contentController,
            "Nội dung phản hồi",
            Icons.text_snippet,
            maxLines: 5,
          ), // Đổi icon và tăng maxLines
          const SizedBox(height: 24),
          _buildSubmitButton(),
        ],
      ),
    ),
  );

  Widget _buildInputField(
    TextEditingController controller,
    String label,
    IconData icon, {
    int maxLines = 1,
    bool isRequired = true,
  }) => // Thêm tham số isRequired
  TextFormField(
    controller: controller,
    maxLines: maxLines,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blueGrey), // Đổi màu icon
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)), // Đổi bo góc
      ),
    ),
    validator: (value) {
      if (isRequired && (value == null || value.isEmpty)) {
        return "Trường $label không được để trống";
      }
      if (label.contains("Email") &&
          value!.isNotEmpty &&
          !value.contains('@')) {
        return "Email không hợp lệ";
      }
      return null;
    },
  );

  Widget _buildRatingDropdown() => DropdownButtonFormField<int>(
    value: _selectedRating,
    decoration: const InputDecoration(
      labelText: "Mức độ hài lòng", // Đổi label
      prefixIcon: Icon(
        Icons.star_rate_rounded,
        color: Colors.blueGrey,
      ), // Đổi icon
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)), // Đổi bo góc
      ),
    ),
    items: List.generate(
      5,
      (i) => DropdownMenuItem(
        value: i + 1,
        child: Text(
          "${i + 1} Sao",
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    ), // Đổi cách hiển thị
    onChanged: (v) => setState(() => _selectedRating = v!),
  );

  Widget _buildSubmitButton() => Center(
    child: FilledButton.icon(
      // Dùng FilledButton thay cho ElevatedButton
      onPressed: _handleSubmit,
      icon: const Icon(Icons.send_rounded, size: 20), // Đổi icon
      label: const Text(
        "GỬI PHẢN HỒI",
        style: TextStyle(fontWeight: FontWeight.bold),
      ), // Đổi chữ
      style: FilledButton.styleFrom(
        backgroundColor: Colors.blueGrey, // Đổi màu nút
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );

  void _handleSubmit() {
    // Đổi tên hàm
    if (_formGlobalKey.currentState!.validate()) {
      // Logic xử lý phản hồi ở đây
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Phản hồi đã được gửi. Đánh giá: $_selectedRating sao. Tên: ${_nameController.text}",
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating, // Thay đổi hành vi SnackBar
        ),
      );
      // Có thể clear form sau khi submit:
      // _nameController.clear();
      // _emailController.clear();
      // _contentController.clear();
      // setState(() => _selectedRating = 5);
    }
  }
}
