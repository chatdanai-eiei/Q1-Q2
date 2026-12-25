
import 'config.dart';

// ตรวจสอบชื่อหนังสือ
String? validateTitle(String? v) {
  // ตัดช่องว่างหน้าและหลัง
  final title = v?.trim() ?? '';

  // ตรวจสอบว่ามีการกรอกข้อมูลหรือไม่
  if (title.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }

  // ตรวจสอบความยาวขั้นต่ำตามรหัสนักศึกษา
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }

  return null;
}

// ตรวจสอบจำนวนหน้า
String? validatePages(String? v) {
  // แปลงข้อความเป็นจำนวนเต็ม
  final pages = int.tryParse(v?.trim() ?? '');

  // ตรวจสอบว่าเป็นจำนวนเต็มหรือไม่
  if (pages == null) {
    return 'กรุณากรอกจำนวนหน้าเป็นจำนวนเต็ม';
  }

  // ตรวจสอบช่วงจำนวนหน้า
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }

  return null;
}

// แสดงเงื่อนไขของหนังสือ
String limitsText() =>
    'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
