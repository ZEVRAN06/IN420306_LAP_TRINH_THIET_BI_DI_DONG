import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/user_model.dart';

class UserService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final DatabaseReference _dbRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://bai-thuc-hanh-6-default-rtdb.firebaseio.com',
  ).ref();

  User? get currentUser => _auth.currentUser;

  Future<bool> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  }) async {
    final res = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = res.user;
    if (user == null) return false;

    try {
      await user.updateDisplayName(fullName);

      final newUser = UserModel(
        id: user.uid,
        fullName: fullName,
        email: user.email ?? email,
        phone: phone,
        role: 'User',
        status: 'Active',
        createdAt: DateTime.now().toIso8601String(),
      );

      await _dbRef.child('users/${user.uid}').set(newUser.toMap());
      return true;
    } catch (_) {
      await _auth.signOut();
      rethrow;
    }
  }

  Future<void> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Stream<UserModel?> getUserStream(String uid) {
    return _dbRef.child('users/$uid').onValue.map((event) {
      if (!event.snapshot.exists) return null;
      return UserModel.fromSnapshot(event.snapshot);
    });
  }

  Stream<List<UserModel>> getAllUsersStream() {
    return _dbRef.child('users').onValue.map((event) {
      return event.snapshot.children
          .map((snapshot) => UserModel.fromSnapshot(snapshot))
          .toList();
    });
  }

  Future<void> updateProfile(String fullName, String phone) async {
    final user = _auth.currentUser!;

    await _dbRef.child('users/${user.uid}').update({
      'fullName': fullName,
      'phone': phone,
    });

    await user.updateDisplayName(fullName);
  }

  Future<void> changePassword(
    String oldPassword,
    String newPassword,
  ) async {
    final user = _auth.currentUser!;

    final credential = EmailAuthProvider.credential(
      email: user.email!,
      password: oldPassword,
    );

    await user.reauthenticateWithCredential(credential);
    await user.updatePassword(newPassword);
  }

  Future<void> updateUserRole(String uid, String newRole) async {
    await _dbRef.child('users/$uid').update({
      'role': newRole,
    });
  }

  Future<void> updateUserStatus(String uid, String newStatus) async {
    await _dbRef.child('users/$uid').update({
      'status': newStatus,
    });
  }

  Future<void> deleteUser(String uid) async {
    await _dbRef.child('users/$uid').remove();
  }

  Stream<bool> get connectionStream {
    return _dbRef.child('.info/connected').onValue.map(
      (event) => event.snapshot.value == true,
    );
  }

  String getErrorMessage(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'weak-password':
          return 'Mật khẩu quá yếu';
        case 'email-already-in-use':
          return 'Email đã được sử dụng';
        case 'user-not-found':
          return 'Không tìm thấy tài khoản';
        case 'wrong-password':
          return 'Mật khẩu không đúng';
        case 'invalid-credential':
          return 'Email hoặc mật khẩu không đúng';
        case 'invalid-email':
          return 'Email không hợp lệ';
        case 'network-request-failed':
          return 'Lỗi kết nối mạng';
        case 'user-disabled':
          return 'Tài khoản đã bị khóa';
        case 'requires-recent-login':
          return 'Vui lòng đăng nhập lại';
        case 'operation-not-allowed':
          return 'Hãy bật Email/Password trong Firebase Authentication';
        default:
          return error.message ?? 'Có lỗi xác thực xảy ra';
      }
    }

    return error.toString();
  }
}