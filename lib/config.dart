
/// ตั้งค่าตามรหัสนักศึกษาของแต่ละคน

// รหัสนักศึกษาของฉัตรดนัย
const studentId = '67100263';

// ดึงตัวเลขจากท้ายรหัสนักศึกษา
int _digit(int fromEnd) =>
    int.parse(studentId[studentId.length - 1 - fromEnd]);

// ความยาวชื่อหนังสือขั้นต่ำ
final int minTitle = 3 + _digit(0) % 3;

// จำนวนหน้าสูงสุด
final int maxPages = 300 + 100 * (_digit(1) % 5);
