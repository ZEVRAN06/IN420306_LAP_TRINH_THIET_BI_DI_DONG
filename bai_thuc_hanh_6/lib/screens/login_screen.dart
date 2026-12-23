import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final service = UserService();

  bool loading = false;

  bool validEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(value);
  }

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      await service.signIn(
        email.text.trim(),
        password.text,
      );
    } catch (e) {
      if (mounted) message(service.getErrorMessage(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> forgotPassword() async {
    if (!validEmail(email.text.trim())) {
      message('Vui lòng nhập email hợp lệ');
      return;
    }

    setState(() => loading = true);

    try {
      await service.resetPassword(email.text.trim());

      if (mounted) {
        message('Hãy kiểm tra email để đặt lại mật khẩu');
      }
    } catch (e) {
      if (mounted) message(service.getErrorMessage(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const Icon(
                  Icons.account_circle,
                  size: 90,
                  color: Colors.green,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                  ),
                  validator: (value) =>
                      validEmail(value?.trim() ?? '')
                          ? null
                          : 'Email không hợp lệ',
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
                      onPressed: login,
                      child: const Text('Đăng nhập'),
                    ),
                  ),
                TextButton(
                  onPressed: loading ? null : forgotPassword,
                  child: const Text('Quên mật khẩu?'),
                ),
                TextButton(
                  onPressed: loading
                      ? null
                      : () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const RegisterScreen(),
                            ),
                          ),
                  child: const Text('Đăng ký tài khoản'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}