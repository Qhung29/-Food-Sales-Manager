import 'package:flutter/material.dart';

class StaffHome extends StatelessWidget {
  const StaffHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang nhân viên')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Chào nhân viên 👋'),
            SizedBox(height: 12),
            Text('Tại đây bạn có thể tạo đơn và xem ca làm'),
          ],
        ),
      ),
    );
  }
}
