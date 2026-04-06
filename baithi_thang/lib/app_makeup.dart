import 'package:flutter/material.dart';
// ĐÃ ĐỔI TÊN PACKAGE MỚI
import 'package:flutter_baithi_Thang/services/app_service.dart';
import 'package:flutter_baithi_Thang/entities/make_up.dart';
import 'package:flutter_baithi_Thang/data_cart.dart';
import 'package:flutter_baithi_Thang/trang_thanh_toan.dart';

// ... (Giữ nguyên phần code logic bên dưới)
class TrangBanMakeUp extends StatefulWidget {
  final String role;
  const TrangBanMakeUp({super.key, required this.role});

  @override
  State<TrangBanMakeUp> createState() => _TrangBanMakeUpState();
}

class _TrangBanMakeUpState extends State<TrangBanMakeUp> {
  late Future<List<MakeUp>> _future;
  int _bottomNavIndex = 0; // 0: Cửa hàng, 1: Giỏ hàng, 2: Tài khoản

  @override
  void initState() {
    super.initState();
    _future = ApiService.layDanhSachMakeUp();
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.role == 'admin';
    const themeColor = Colors.pinkAccent;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F9),
      body: Stack(
        children: [
          // PHẦN THÂN: Thêm Padding bottom 100 để không bị thanh Nav che nút Đặt hàng
          Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: _buildBody(isAdmin, themeColor),
          ),

          // THANH ĐIỀU HƯỚNG NỔI (FLOATING BOTTOM NAV)
          _buildFloatingBottomNav(themeColor),
        ],
      ),
    );
  }

  // --- HÀM ĐIỀU HƯỚNG NỘI DUNG ---
  Widget _buildBody(bool isAdmin, Color themeColor) {
    if (_bottomNavIndex == 1) return const TrangThanhToan();
    if (_bottomNavIndex == 2) return _buildAccountPage(themeColor);

    // Mặc định là Trang Cửa hàng (Tab 0)
    return Column(
      children: [
        _buildHeader(themeColor), // Chỉ hiện Header ở Tab Cửa hàng
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPromotionBanner(themeColor),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "Dành cho bạn ✨",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                _buildProductGrid(isAdmin, themeColor),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ================= 1. PHẦN ĐẦU (CHỈ HIỆN Ở SHOP) =================
  Widget _buildHeader(Color themeColor) {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: themeColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bảo Thắng Beauty",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  Text(
                    "Chào buổi sáng! ✨",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              CircleAvatar(
                backgroundColor: themeColor.withOpacity(0.1),
                child: Icon(Icons.notifications_none, color: themeColor),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm mỹ phẩm, nước hoa...",
                border: InputBorder.none,
                icon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= 2. PHẦN THÂN (PRODUCT GRID) =================
  Widget _buildPromotionBanner(Color themeColor) {
    return Container(
      margin: const EdgeInsets.all(20),
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [themeColor, themeColor.withOpacity(0.7)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "SIÊU ƯU ĐÃI",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            Text(
              "Giảm giá 30% cho thành viên mới",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(bool isAdmin, Color themeColor) {
    return FutureBuilder<List<MakeUp>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(50),
              child: CircularProgressIndicator(),
            ),
          );
        }
        final list = snapshot.data ?? [];
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.65,
          ),
          itemCount: list.length,
          itemBuilder: (context, i) {
            final item = list[i];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      child: Image.network(item.hinhAnh, fit: BoxFit.contain),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.ten,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          "${item.gia.toStringAsFixed(0)}đ",
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeColor,
                            minimumSize: const Size(double.infinity, 32),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            setState(
                              () => GioHangData.danhSachTrongGio.add(item),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Đã thêm ${item.ten}"),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: const Text(
                            "THÊM",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ================= 3. PHẦN TÀI KHOẢN (ĐÃ CẬP NHẬT TÊN) =================
  Widget _buildAccountPage(Color themeColor) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 80, 20, 100),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=1887&auto=format&fit=crop",
            ),
          ),
        ),
        const SizedBox(height: 15),
        const Center(
          child: Text(
            "Phan Ngọc Bảo Thắng",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        const Center(
          child: Text(
            "baothang.media203@gmail.com",
            style: TextStyle(color: Colors.pinkAccent),
          ),
        ),
        const Center(
          child: Text(
            "SĐT: 0795596255",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ),
        const SizedBox(height: 30),
        _accountTile(Icons.history, "Lịch sử mua hàng"),
        _accountTile(Icons.favorite_border, "Sản phẩm yêu thích"),
        _accountTile(Icons.location_on_outlined, "Địa chỉ nhận hàng"),
        _accountTile(Icons.settings_outlined, "Cài đặt tài khoản"),
        const SizedBox(height: 30),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text(
            "ĐĂNG XUẤT",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _accountTile(IconData i, String t) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(i, color: Colors.pinkAccent),
        title: Text(t),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  // ================= 4. PHẦN DƯỚI (BOTTOM NAV NỔI) =================
  Widget _buildFloatingBottomNav(Color themeColor) {
    return Positioned(
      bottom: 20,
      left: 25,
      right: 25,
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, Icons.home, 0, themeColor),
            // ICON GIỎ HÀNG NỔI BẬT Ở GIỮA
            _cartNavItem(themeColor),
            _navItem(Icons.person_outline, Icons.person, 2, themeColor),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    IconData activeIcon,
    int index,
    Color themeColor,
  ) {
    bool isSel = _bottomNavIndex == index;
    return IconButton(
      icon: Icon(
        isSel ? activeIcon : icon,
        color: isSel ? themeColor : Colors.grey,
        size: 28,
      ),
      onPressed: () => setState(() => _bottomNavIndex = index),
    );
  }

  Widget _cartNavItem(Color themeColor) {
    bool isSel = _bottomNavIndex == 1;
    return GestureDetector(
      onTap: () => setState(() => _bottomNavIndex = 1),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: isSel ? themeColor : Colors.black87,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart,
              color: Colors.white,
              size: 24,
            ),
          ),
          if (GioHangData.danhSachTrongGio.isNotEmpty)
            Positioned(
              top: 0,
              right: 0,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.red,
                child: Text(
                  "${GioHangData.danhSachTrongGio.length}",
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
