import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/user_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final fullName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final service = UserService();

  bool loading = false;

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final result = await service.registerUser(
        fullName: fullName.text.trim(),
        email: email.text.trim(),
        password: password.text,
        phone: phone.text.trim(),
      );

      if (!mounted) return;

      if (result) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đăng ký thành công'),
          ),
        );

        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đăng ký thất bại'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(service.getErrorMessage(e)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    fullName.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: fullName,
                  decoration: const InputDecoration(
                    labelText: 'Họ và tên',
                  ),
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'Vui lòng nhập họ tên'
                          : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                  ),
                  validator: (value) =>
                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value?.trim() ?? '')
                          ? null
                          : 'Email không hợp lệ',
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Số điện thoại',
                  ),
                  validator: (value) =>
                      RegExp(r'^[0-9]{10}$').hasMatch(value ?? '')
                          ? null
                          : 'Số điện thoại phải có 10 số',
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Mật khẩu',
                  ),
                  validator: (value) =>
                      value == null || value.length < 6
                          ? 'Mật khẩu tối thiểu 6 ký tự'
                          : null,
                ),
                const SizedBox(height: 20),
                if (loading)
                  const CircularProgressIndicator()
                else
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: register,
                      child: const Text('Đăng ký'),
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