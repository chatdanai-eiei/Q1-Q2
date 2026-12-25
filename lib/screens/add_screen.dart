
import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  // ใช้ตรวจสอบ Form
  final _formKey = GlobalKey<FormState>();

  // Controller สำหรับอ่านข้อความจากช่องกรอก
  final _titleController = TextEditingController();
  final _pagesController = TextEditingController();

  // คืนทรัพยากร Controller เมื่อออกจากหน้า
  @override
  void dispose() {
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มหนังสือ'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              // ช่องกรอกชื่อหนังสือ
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อหนังสือ',
                ),
                validator: validateTitle,
              ),

              const SizedBox(height: 20),

              // ช่องกรอกจำนวนหน้า
              TextFormField(
                controller: _pagesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'จำนวนหน้า',
                ),
                validator: validatePages,
              ),

              const SizedBox(height: 25),

              // ปุ่มบันทึกหนังสือ
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // บันทึกได้เมื่อข้อมูลผ่านทุกช่อง
                    if (_formKey.currentState!.validate()) {

                      // สร้าง Book จากข้อมูลที่กรอก
                      final book = Book(
                        _titleController.text.trim(),
                        int.parse(_pagesController.text.trim()),
                      );

                      // ส่ง Book กลับไปยัง Home
                      Navigator.pop(context, book);
                    }
                  },
                  child: const Text('บันทึก'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
