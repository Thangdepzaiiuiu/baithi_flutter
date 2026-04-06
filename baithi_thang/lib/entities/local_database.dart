// File: lib/local_database.dart

class LocalDatabase {
  // Đây là "cuốn sổ tay" lưu trữ tài khoản tạm thời trong RAM.
  // Mình tạo sẵn 1 tài khoản Admin để bạn test nhé.
  static List<Map<String, String>> danhSachTaiKhoan = [
    {
      "email": "admin@gmail.com",
      "password": "123",
      "name": "Quản trị viên",
      "role": "admin",
    },
  ];
}
