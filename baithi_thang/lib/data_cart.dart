import 'entities/make_up.dart';

class GioHangData {
  // Đổi thành List<MakeUp>
  static List<MakeUp> danhSachTrongGio = [];

  // Hàm tính tổng tiền giỏ hàng
  static double tinhTongTien() {
    double tong = 0;
    for (var item in danhSachTrongGio) {
      tong += item.gia;
    }
    return tong;
  }
}
