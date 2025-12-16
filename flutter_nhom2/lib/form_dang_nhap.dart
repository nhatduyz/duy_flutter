import 'package:flutter/material.dart';

class SimpleLoginForm extends StatefulWidget {
  const SimpleLoginForm({super.key});
  @override
  State<SimpleLoginForm> createState() => _SimpleLoginFormState();
}

class _SimpleLoginFormState extends State<SimpleLoginForm> {
  final _loginFormKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLoginSubmission() {
    if (_loginFormKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Đăng nhập thành công với tài khoản: ${_usernameController.text}',
          ),
          backgroundColor: Colors.indigo.shade600,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  InputDecoration _createInputDecoration(
    String label,
    IconData icon, {
    bool? toggle,
    VoidCallback? onTap,
  }) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: Colors.indigo),
    border: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
    suffixIcon: toggle == null
        ? null
        : IconButton(
            icon: Icon(toggle ? Icons.visibility_off : Icons.visibility),
            onPressed: onTap,
          ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Biểu mẫu Đăng nhập Đơn giản"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _loginFormKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _usernameController,
                  decoration: _createInputDecoration(
                    'Tên người dùng hoặc Email',
                    Icons.account_circle,
                  ),
                  validator: (v) =>
                      v!.isEmpty ? 'Vui lòng nhập tên người dùng' : null,
                ),
                const SizedBox(height: 18),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  decoration: _createInputDecoration(
                    'Mật khẩu',
                    Icons.lock_rounded, // Đổi icon
                    toggle: !_isPasswordVisible,
                    onTap: () => setState(
                      () => _isPasswordVisible = !_isPasswordVisible,
                    ),
                  ),
                  validator: (v) =>
                      v!.isEmpty ? 'Vui lòng nhập mật khẩu' : null,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    // Dùng FilledButton
                    onPressed: _handleLoginSubmission,
                    icon: const Icon(Icons.arrow_forward_ios),
                    label: const Text(
                      'ĐĂNG NHẬP NGAY',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ), // Tăng kích thước chữ
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ), // Tăng padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ), // Đổi bo góc
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
