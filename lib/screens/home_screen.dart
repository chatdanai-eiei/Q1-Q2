
import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Home เป็นเจ้าของรายการหนังสือเพียงที่เดียว
  final List<Book> books = [];

  // นับจำนวนหนังสือที่อ่านจบแล้ว
  int get finishedCount =>
      books.where((book) => book.finished).length;

  // เปิดหน้า Add และรอรับข้อมูลหนังสือ
  Future<void> _addBook() async {
    final result = await Navigator.push<Book>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddScreen(),
      ),
    );

    // ตรวจสอบว่า Home ยังอยู่บนหน้าจอหรือไม่
    if (!mounted) return;

    // เพิ่มหนังสือเมื่อได้รับข้อมูลกลับมา
    if (result != null) {
      setState(() {
        books.add(result);
      });
    }
  }

  // เปิดหน้า Detail และรอผลการอ่านจบ
  Future<void> _openDetail(Book book) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(book: book),
      ),
    );

    // ตรวจสอบว่า Widget ยังทำงานอยู่
    if (!mounted) return;

    // อัปเดตหน้าจอเมื่ออ่านจบแล้ว
    if (result == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('บันทึกการอ่าน · $studentId'),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          // แสดงจำนวนหนังสือที่อ่านจบ
          Text('อ่านจบ $finishedCount/${books.length} เล่ม'),

          const SizedBox(height: 15),

          // ถ้ายังไม่มีหนังสือให้แสดงข้อความ
          Expanded(
            child: books.isEmpty
                ? const Center(
                    child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
                  )

                // แสดงรายการหนังสือทั้งหมด
                : ListView.builder(
                    itemCount: books.length,

                    itemBuilder: (context, index) {
                      final book = books[index];

                      // ใช้ Row แทน ListTile ตามโจทย์
                      return InkWell(
                        onTap: () => _openDetail(book),

                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),

                          child: Row(
                            children: [
                              // แสดงจำนวนหน้าด้วย CircleAvatar
                              CircleAvatar(
                                child: Text('${book.pages}'),
                              ),

                              const SizedBox(width: 12),

                              // Expanded ป้องกันชื่อยาวล้นจอ
                              Expanded(
                                child: Text(
                                  book.title,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 8),

                              // แสดงไอคอนตามสถานะหนังสือ
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ปุ่มเพิ่มหนังสือ
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      ),
    );
  }
}
