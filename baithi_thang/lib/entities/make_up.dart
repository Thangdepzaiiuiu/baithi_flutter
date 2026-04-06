class MakeUp {
  final String ten;
  final String thuongHieu;
  final String hinhAnh;
  final double gia;

  MakeUp({
    required this.ten,
    required this.thuongHieu,
    required this.hinhAnh,
    required this.gia,
  });

  factory MakeUp.fromJson(Map<String, dynamic> json) {
    // Xử lý giá tiền: API Makeup trả giá ở dạng chuỗi (VD: "14.99") hoặc đôi khi bị null
    double parsedPrice = 0.0;
    if (json['price'] != null) {
      // Ép kiểu an toàn từ String sang Double
      parsedPrice = double.tryParse(json['price'].toString()) ?? 0.0;
    }

    return MakeUp(
      ten: json['name'] ?? 'Sản phẩm làm đẹp',
      thuongHieu: json['brand'] ?? 'Maybelline',
      // API này chứa link ảnh ở trường 'image_link'
      hinhAnh: json['image_link'] ?? 'https://via.placeholder.com/150',
      // Quy đổi USD sang VNĐ (nhân 24,000). Nếu sản phẩm nào bị thiếu giá, tự động gán là 150.000 đ
      gia: parsedPrice > 0 ? parsedPrice * 24000 : 150000.0,
    );
  }

  // Khúc này cực kỳ quan trọng: Giúp Giỏ hàng nhận diện đúng sản phẩm trùng nhau để tăng số lượng
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MakeUp && runtimeType == other.runtimeType && ten == other.ten;

  @override
  int get hashCode => ten.hashCode;
}
