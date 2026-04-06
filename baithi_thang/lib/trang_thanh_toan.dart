import 'package:flutter/material.dart';
import 'entities/make_up.dart';
import 'data_cart.dart';

class TrangThanhToan extends StatefulWidget {
  const TrangThanhToan({super.key});

  @override
  State<TrangThanhToan> createState() => _TrangThanhToanState();
}

class _TrangThanhToanState extends State<TrangThanhToan> {
  Map<MakeUp, int> _demSoLuong(List<MakeUp> ds) {
    final map = <MakeUp, int>{};
    for (var item in ds) {
      map[item] = (map[item] ?? 0) + 1;
    }
    return map;
  }

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  String _phuongThucThanhToan = 'Thanh toán khi nhận hàng (COD)';
  final List<String> _danhSachPhuongThuc = [
    'Thanh toán khi nhận hàng (COD)',
    'Chuyển khoản ngân hàng',
    'Ví điện tử MoMo',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.pink;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Giỏ hàng & Thanh toán",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: themeColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GioHangData.danhSachTrongGio.isEmpty
          ? const Center(child: Text("Giỏ hàng của bạn đang trống"))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        "Sản phẩm đã chọn",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildProductList(),
                      const SizedBox(height: 20),
                      const Text(
                        "Thông tin giao hàng",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildForm(),
                    ],
                  ),
                ),
                _buildBottom(themeColor),
              ],
            ),
    );
  }

  Widget _buildProductList() {
    final dsGop = _demSoLuong(GioHangData.danhSachTrongGio);
    final keys = dsGop.keys.toList();

    return Column(
      children: keys.map((item) {
        final sl = dsGop[item]!;

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: Image.network(
              item.hinhAnh,
              width: 50,
              height: 50,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.image_not_supported),
            ),
            title: Text(item.ten, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(
              "${item.gia.toStringAsFixed(0)} đ",
              style: const TextStyle(color: Colors.red),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () =>
                      setState(() => GioHangData.danhSachTrongGio.remove(item)),
                ),
                Text(
                  "$sl",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: Colors.pink,
                  ),
                  onPressed: () =>
                      setState(() => GioHangData.danhSachTrongGio.add(item)),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _input(_nameController, "Họ và Tên"),
          const SizedBox(height: 10),
          _input(_phoneController, "Số điện thoại"),
          const SizedBox(height: 10),
          _input(_addressController, "Địa chỉ"),
          const SizedBox(height: 10),
          DropdownButtonFormField(
            decoration: const InputDecoration(border: OutlineInputBorder()),
            value: _phuongThucThanhToan,
            items: _danhSachPhuongThuc
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => _phuongThucThanhToan = v!),
          ),
        ],
      ),
    );
  }

  Widget _input(TextEditingController c, String label) {
    return TextFormField(
      controller: c,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (v) => v!.isEmpty ? "Không được để trống" : null,
    );
  }

  Widget _buildBottom(Color themeColor) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        16,
        16,
        16,
        20,
      ), // Tăng số cuối lên 20 hoặc 30
      decoration: BoxDecoration(
        color: Colors.white,
        // Thêm bóng đổ nhẹ để phân biệt với nội dung phía trên
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tổng thanh toán:", style: TextStyle(fontSize: 16)),
                Text(
                  "${GioHangData.tinhTongTien().toStringAsFixed(0)} đ",
                  style: TextStyle(
                    color: themeColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: _handleOrder,
              child: const Text(
                "ĐẶT HÀNG NGAY",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleOrder() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Đặt hàng thành công!"),
          backgroundColor: Colors.green,
        ),
      );
      setState(() => GioHangData.danhSachTrongGio.clear());
      Navigator.pop(context);
    }
  }
}
