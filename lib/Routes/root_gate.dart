import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:manager_food/Screen/Auth/staff_home.dart';
import 'package:manager_food/Services/user_service.dart';
import 'package:manager_food/model/UserModel.dart';
import 'package:manager_food/screen/admin/admin_home.dart';

import 'package:manager_food/screen/common/loading_screen.dart';

class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const LoadingScreen(); // hoặc redirect về LoginScreen nếu muốn
    }

    return FutureBuilder<UserModel?>(
      future: UserService().fetchUser(uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingScreen(); // đang load dữ liệu user
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return const Scaffold(body: Center(child: Text('Không tìm thấy người dùng')));
        }

        final user = snapshot.data!;
        return user.isAdmin ? const AdminHome() : const StaffHome();
      },
    );
  }
}
