import 'package:flutter/material.dart';

import 'api_service.dart';
import 'cat_card.dart';
import 'fact_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => const AuthForm();
}

class AuthForm extends StatefulWidget {
  const AuthForm({super.key, this.register = false});
  final bool register;
  String get title => register ? "Đăng ký" : "Đăng nhập";

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final email = TextEditingController();
  final password = TextEditingController();

  String error = '';
  bool loading = false;

  Future<void> submit() async {
    if (email.text.trim().isEmpty || password.text.isEmpty) {
      setState(() {
        error = 'Vui lòng nhập đầy đủ thông tin';
      });
      return;
    }

    setState(() {
      loading = true;
      error = '';
    });

    final result = await (widget.register ? registerAPI : loginAPI)(
      email.text.trim(),
      password.text,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
      error = result ?? '';
    });

    if (result == null) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const FactScreen()),
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const demoEmail = 'eve.holt@reqres.in';
    final demoPassword = widget.register ? 'pistol' : 'cityslicka';
    return Scaffold(
      appBar: widget.register ? AppBar() : null,
      body: SafeArea(
        child: CatCard(
          title: widget.title,
          children: [
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mật khẩu'),
            ),
            const SizedBox(height: 15),

            if (error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(error, style: const TextStyle(color: Colors.red)),
              ),

            ElevatedButton(
              onPressed: loading ? null : submit,
              child: Text(loading ? 'Đang xử lý...' : widget.title),
            ),

            if (!widget.register)
              TextButton(
                onPressed: loading
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                child: const Text('Đăng ký tài khoản'),
              ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F7F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  const Text(
                    'Tài khoản mẫu ReqRes',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF174C46),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text('Email: $demoEmail'),
                  Text('Mật khẩu: $demoPassword'),
                  if (widget.register)
                    const Text(
                      'ReqRes chỉ hỗ trợ đăng ký bằng email mẫu.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13),
                    ),
                  TextButton(
                    child: const Text('Điền tài khoản mẫu'),
                    onPressed: loading
                        ? null
                        : () {
                            FocusScope.of(context).unfocus();
                            email.text = demoEmail;
                            password.text = demoPassword;
                            setState(() => error = '');
                          },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}
