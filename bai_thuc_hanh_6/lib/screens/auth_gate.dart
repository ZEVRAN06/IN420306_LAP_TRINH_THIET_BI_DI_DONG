import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final service = UserService();
  final authStream = FirebaseAuth.instance.authStateChanges();

  Widget loading() {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }

  Widget notice(String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thông báo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => service.signOut(),
              child: const Text('Đăng xuất'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: authStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return notice('Lỗi xác thực');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return loading();
        }

        final authUser = snapshot.data;

        if (authUser == null) {
          return const LoginScreen();
        }

        return StreamBuilder<UserModel?>(
          key: ValueKey(authUser.uid),
          stream: service.getUserStream(authUser.uid),
          builder: (context, userSnapshot) {
            if (userSnapshot.hasError) {
              return notice('Không thể tải hồ sơ');
            }

            if (userSnapshot.connectionState ==
                ConnectionState.waiting) {
              return loading();
            }

            final user = userSnapshot.data;

            if (user == null) {
              return notice('Hồ sơ không tồn tại');
            }

            if (user.status != 'Active') {
              return notice('Tài khoản đã bị khóa');
            }

            return ProfileScreen(
              key: ValueKey(user.id),
              user: user,
            );
          },
        );
      },
    );
  }
}