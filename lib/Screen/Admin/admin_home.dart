import 'package:flutter/material.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang quản lý')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Chào Admin 👑'),
            SizedBox(height: 12),
            Text('Tại đây bạn có thể quản lý món, đơn, nhân viên...'),
          ],
        ),
      ),
    );
  }
}
