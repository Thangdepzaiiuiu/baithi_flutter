import 'dart:convert';
import 'package:http/http.dart' as http;
import '../entities/make_up.dart';

class ApiService {
  static Future<List<MakeUp>> layDanhSachMakeUp() async {
    // Gọi API từ Makeup API (lấy danh sách sản phẩm hãng Maybelline)
    final url = Uri.parse(
      'https://makeup-api.herokuapp.com/api/v1/products.json?brand=maybelline',
    );

    final res = await http.get(url);

    if (res.statusCode == 200) {
      // API Makeup trả về trực tiếp một mảng (List) nên ta parse thẳng luôn
      final List<dynamic> productsData = jsonDecode(res.body);

      return productsData.map((e) => MakeUp.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi API: Không thể tải dữ liệu");
    }
  }
}
