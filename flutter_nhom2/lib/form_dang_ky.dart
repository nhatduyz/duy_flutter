import 'package:flutter/material.dart';

class AccountRegistrationForm extends StatefulWidget {
  // Đổi tên class
  const AccountRegistrationForm({super.key});
  @override
  State<AccountRegistrationForm> createState() =>
      _AccountRegistrationFormState();
}

class _AccountRegistrationFormState extends State<AccountRegistrationForm> {
  final _regFormKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailAddressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPassController = TextEditingController();
  bool _showPass = false, _showConfirmPass = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailAddressController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  void _submitRegistration() {
    // Đổi tên hàm
    if (_regFormKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Đăng ký tài khoản thành công cho: ${_fullNameController.text}!',
          ),
          backgroundColor: Colors.green.shade700,
        ),
      );
    }
  }

  InputDecoration _getInputDecoration(
    String label,
    IconData icon, {
    bool? isPasswordToggle,
    VoidCallback? onTapToggle,
  }) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: Colors.deepOrange),
    border: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
    suffixIcon: isPasswordToggle == null
        ? null
        : IconButton(
            icon: Icon(
              isPasswordToggle ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: onTapToggle,
          ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tạo Tài Khoản Mới"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _regFormKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _fullNameController,
                  decoration: _getInputDecoration(
                    'Họ và Tên',
                    Icons.person_rounded,
                  ), // Đổi icon
                  validator: (v) =>
                      v!.isEmpty ? 'Vui lòng nhập đầy đủ họ tên' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailAddressController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _getInputDecoration(
                    'Địa chỉ Email',
                    Icons.email_rounded,
                  ), // Đổi icon
                  validator: (v) => v!.contains('@') && v.contains('.')
                      ? null
                      : 'Email không đúng định dạng',
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _getInputDecoration('Số điện thoại', Icons.phone),
                  validator: (v) =>
                      v!.isEmpty ? 'Vui lòng nhập số điện thoại' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_showPass,
                  decoration: _getInputDecoration(
                    'Mật khẩu',
                    Icons.lock_open_rounded,
                    isPasswordToggle: !_showPass,
                    onTapToggle: () => setState(() => _showPass = !_showPass),
                  ),
                  validator: (v) =>
                      v!.length < 8 ? 'Mật khẩu phải có ít nhất 8 ký tự' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _confirmPassController,
                  obscureText: !_showConfirmPass,
                  decoration: _getInputDecoration(
                    'Xác nhận mật khẩu',
                    Icons.lock_reset_rounded,
                    isPasswordToggle: !_showConfirmPass,
                    onTapToggle: () =>
                        setState(() => _showConfirmPass = !_showConfirmPass),
                  ),
                  validator: (v) => v != _passwordController.text
                      ? 'Mật khẩu xác nhận không khớp'
                      : null,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitRegistration,
                    icon: const Icon(Icons.person_add_alt_1_rounded),
                    label: const Text(
                      'TẠO TÀI KHOẢN',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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
