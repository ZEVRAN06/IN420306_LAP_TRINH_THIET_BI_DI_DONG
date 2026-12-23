import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import 'user_management_screen.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel user;

  const ProfileScreen({
    super.key,
    required this.user,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final service = UserService();
  late final connectionStream = service.connectionStream;

  bool loading = false;
  bool showManagement = false;

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Future<void> runAction(
    Future<void> Function() action,
    String success,
  ) async {
    setState(() => loading = true);

    try {
      await action();

      if (mounted) message(success);
    } catch (e) {
      if (mounted) message(service.getErrorMessage(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> editProfile() async {
    final formKey = GlobalKey<FormState>();

    String name = widget.user.fullName;
    String phone = widget.user.phone;

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cập nhật thông tin'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: name,
                  onChanged: (value) => name = value,
                  decoration: const InputDecoration(
                    labelText: 'Họ tên',
                  ),
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'Vui lòng nhập họ tên'
                          : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: phone,
                  onChanged: (value) => phone = value,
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
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(dialogContext, true);
              }
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );

    if (!mounted || result != true) return;

    await runAction(
      () => service.updateProfile(name.trim(), phone.trim()),
      'Cập nhật thành công',
    );
  }

  Future<void> changePassword() async {
    final formKey = GlobalKey<FormState>();

    String oldPassword = '';
    String newPassword = '';

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Đổi mật khẩu'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  onChanged: (value) => oldPassword = value,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Mật khẩu cũ',
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty
                          ? 'Vui lòng nhập mật khẩu cũ'
                          : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  onChanged: (value) => newPassword = value,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Mật khẩu mới',
                  ),
                  validator: (value) =>
                      value == null || value.length < 6
                          ? 'Mật khẩu tối thiểu 6 ký tự'
                          : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(dialogContext, true);
              }
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );

    if (!mounted || result != true) return;

    await runAction(
      () => service.changePassword(oldPassword, newPassword),
      'Đổi mật khẩu thành công',
    );
  }

  @override
  void didUpdateWidget(covariant ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.user.role != 'Admin') {
      showManagement = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;

    if (showManagement && user.role == 'Admin') {
      return UserManagementScreen(
        currentUserId: user.id,
        onBack: () => setState(() => showManagement = false),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ cá nhân'),
        actions: [
          IconButton(
            onPressed: loading ? null : () => service.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StreamBuilder<bool>(
            stream: connectionStream,
            builder: (context, snapshot) {
              final connected = snapshot.data == true;

              return Text(
                !snapshot.hasData
                    ? 'Đang kiểm tra kết nối'
                    : connected
                        ? 'Đã kết nối'
                        : 'Mất kết nối',
                style: TextStyle(
                  color: connected ? Colors.green : Colors.orange,
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          const CircleAvatar(
            radius: 45,
            child: Icon(Icons.person, size: 55),
          ),
          const SizedBox(height: 15),
          ListTile(
            title: const Text('Họ và tên'),
            subtitle: Text(user.fullName),
          ),
          ListTile(
            title: const Text('Email'),
            subtitle: Text(user.email),
          ),
          ListTile(
            title: const Text('Số điện thoại'),
            subtitle: Text(user.phone),
          ),
          ListTile(
            title: const Text('Vai trò'),
            subtitle: Text(user.role),
          ),
          ListTile(
            title: const Text('Trạng thái'),
            subtitle: Text(user.status),
          ),
          ListTile(
            title: const Text('Ngày tạo'),
            subtitle: Text(user.createdAt),
          ),
          if (loading)
            const Center(
              child: CircularProgressIndicator(),
            ),
          ElevatedButton(
            onPressed: loading ? null : editProfile,
            child: const Text('Cập nhật thông tin'),
          ),
          ElevatedButton(
            onPressed: loading ? null : changePassword,
            child: const Text('Đổi mật khẩu'),
          ),
          if (user.role == 'Admin')
            FilledButton(
              onPressed: loading
                  ? null
                  : () => setState(() => showManagement = true),
              child: const Text('Quản lý người dùng'),
            ),
          ElevatedButton(
            onPressed: loading ? null : () => service.signOut(),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );
  }
}