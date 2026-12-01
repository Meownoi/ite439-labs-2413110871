Future<String> orderCoffee() async {
  // ได้ข้อความ
  await Future.delayed(const Duration(seconds: 2));
  return 'ลาเต้';
}

Future<int> countCups() async {
  // ได้ตัวเลข
  await Future.delayed(const Duration(seconds: 1));
  return 3;
}

Future<void> cleanTable() async {
  // ไม่คืนค่า
  await Future.delayed(const Duration(seconds: 1));
}
