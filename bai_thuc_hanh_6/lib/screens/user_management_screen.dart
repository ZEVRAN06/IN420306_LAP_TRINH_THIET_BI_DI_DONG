import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserManagementScreen extends StatefulWidget {
  final String currentUserId;
  final VoidCallback onBack;

  const UserManagementScreen({
    super.key,
    required this.currentUserId,
    required this.onBack,
  });

  @override
  State<UserManagementScreen> createState() =>
      _UserManagementScreenState();
}

class _UserManagementScreenState
    extends State<UserManagementScreen> {
  final service = UserService();
  late final usersStream = service.getAllUsersStream();

  bool loading = false;

  Future<void> handleAction(UserModel user, String action) async {
    if (loading || user.id == widget.currentUserId) return;

    if (action == 'delete') {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Xóa hồ sơ'),
          content: Text('Bạn muốn xóa hồ sơ ${user.fullName}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Xóa'),
            ),
          ],
        ),
      );

      if (!mounted || confirm != true) return;
    }

    setState(() => loading = true);

    try {
      if (action == 'role') {
        await service.updateUserRole(
          user.id,
          user.role == 'Admin' ? 'User' : 'Admin',
        );
      } else if (action == 'status') {
        await service.updateUserStatus(
          user.id,
          user.status == 'Active' ? 'Blocked' : 'Active',
        );
      } else if (action == 'delete') {
        await service.deleteUser(user.id);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thao tác thành công'),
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
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) widget.onBack();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back),
          ),
          title: const Text('Quản lý người dùng'),
        ),
        body: StreamBuilder<List<UserModel>>(
          stream: usersStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                child: Text('Không thể tải danh sách'),
              );
            }

            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final users = snapshot.data ?? [];

            if (users.isEmpty) {
              return const Center(
                child: Text('Danh sách người dùng trống'),
              );
            }

            return Column(
              children: [
                if (loading)
                  const LinearProgressIndicator(),
                Expanded(
                  child: ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];

                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person),
                          ),
                          title: Text(user.fullName),
                          subtitle: Text(
                            '${user.email}\n'
                            '${user.phone}\n'
                            '${user.role} - ${user.status}',
                          ),
                          trailing: user.id == widget.currentUserId
                              ? null
                              : PopupMenuButton<String>(
                                  enabled: !loading,
                                  onSelected: (value) =>
                                      handleAction(user, value),
                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      value: 'role',
                                      child: Text(
                                        user.role == 'Admin'
                                            ? 'Chuyển thành User'
                                            : 'Chuyển thành Admin',
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'status',
                                      child: Text(
                                        user.status == 'Active'
                                            ? 'Khóa tài khoản'
                                            : 'Mở khóa tài khoản',
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: Text('Xóa hồ sơ'),
                                    ),
                                  ],
                                ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}