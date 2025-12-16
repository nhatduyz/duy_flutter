import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'profile_screen.dart';

class ApiLoginAndProfile extends StatefulWidget {
  const ApiLoginAndProfile({super.key});

  @override
  State<ApiLoginAndProfile> createState() => _ApiLoginAndProfileState();
}

class _ApiLoginAndProfileState extends State<ApiLoginAndProfile> {
  final _loginFormKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  bool _passwordVisible = false;
  bool _isProcessing = false;
  static const String _defaultUser = 'hoangnhatduy';
  static const String _defaultPass = '030904';

  @override
  void dispose() {
    _usernameController.dispose();
    _passController.dispose();
    super.dispose();
  }

  // Thay thế toàn bộ hàm _handleLogin bằng đoạn code này
  Future<void> _handleLogin() async {
    if (!_loginFormKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);

    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          // Đã có .trim() cho username (rất tốt)
          'username': _usernameController.text.trim(),
          // Thêm .trim() cho password để loại bỏ khoảng trắng thừa
          'password': _passController.text.trim(),
        }),
      );

      setState(() => _isProcessing = false);

      if (response.statusCode == 200) {
        // Đăng nhập thành công, chuyển đến màn hình hồ sơ
        final Map<String, dynamic> userData = jsonDecode(response.body);
        _showSnackBar('Đăng nhập thành công!', isError: false);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => UserProfileScreen(userData: userData),
          ),
        );
      } else {
        // API trả về lỗi 400 (Bad Request)
        final errorData = jsonDecode(response.body);
        _showSnackBar(
          'Đăng nhập thất bại: ${errorData['message'] ?? 'Sai tên đăng nhập hoặc mật khẩu'}',
          isError: true,
        );
      }
    } catch (e) {
      setState(() => _isProcessing = false);
      _showSnackBar(
        'Lỗi kết nối mạng: Vui lòng kiểm tra internet.',
        isError: true,
      );
      print('Login Error: $e');
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đăng nhập API Demo"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _loginFormKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTextField(
                  controller: _usernameController,
                  label: 'Tên người dùng',
                  icon: Icons.account_circle,
                  validator: (value) =>
                      value!.isEmpty ? 'Vui lòng nhập tên người dùng' : null,
                ),
                const SizedBox(height: 18),
                _buildPasswordTextField(),
                const SizedBox(height: 30),
                _buildLoginButton(),
                const SizedBox(height: 20),
                Text(
                  'Tài khoản test: user ($_defaultUser) / pass ($_defaultPass)',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    bool obscureText = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildPasswordTextField() {
    return TextFormField(
      controller: _passController,
      obscureText: !_passwordVisible,
      decoration: InputDecoration(
        labelText: 'Mật khẩu',
        prefixIcon: const Icon(
          Icons.lock_person,
          color: Colors.deepPurple,
        ), // Đổi icon
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _passwordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey.shade600,
          ),
          onPressed: () {
            setState(() => _passwordVisible = !_passwordVisible);
          },
        ),
      ),
      validator: (value) =>
          value!.length < 6 ? 'Mật khẩu phải có ít nhất 6 ký tự' : null,
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isProcessing ? null : _handleLogin,
        icon: _isProcessing
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Icon(Icons.login_rounded),
        label: Text(
          _isProcessing ? 'ĐANG ĐĂNG NHẬP...' : 'ĐĂNG NHẬP',
        ), // Đổi chữ
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
