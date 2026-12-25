
import 'package:flutter/material.dart';

import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  // รับข้อมูล Book จาก Home ผ่าน Constructor
  final Book book;

  const DetailScreen({
    super.key,
    required this.book,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายละเอียด'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // แสดงชื่อหนังสือ
            Text(
              book.title,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 15),

            // แสดงจำนวนหน้า
            Text('จำนวนหน้า: ${book.pages}'),

            const SizedBox(height: 30),

            // ปุ่มทำเครื่องหมายอ่านจบ
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // เปลี่ยนสถานะหนังสือเป็นอ่านจบ
                  book.finished = true;

                  // ส่งค่า true กลับไปยัง Home
                  Navigator.pop(context, true);
                },
                child: const Text('อ่านจบแล้ว'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
