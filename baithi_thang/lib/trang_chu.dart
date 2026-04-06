import 'package:flutter/material.dart';
import 'package:flutter_baithi_Thang/form_dang_nhap.dart';
import 'package:flutter_baithi_Thang/app_makeup.dart';

// ... (Giữ nguyên phần code logic bên dưới)
class TrangChu extends StatefulWidget {
  final String role;
  final String name;
  final String email;

  const TrangChu({
    super.key,
    required this.role,
    required this.name,
    required this.email,
  });

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  int _selectedIndex = 0; // 0: Home, 1: Tác giả

  @override
  Widget build(BuildContext context) {
    bool isAdmin = widget.role == 'admin';
    const themeColor = Colors.pinkAccent;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F9),
      appBar: _selectedIndex == 1
          ? null
          : AppBar(
              title: const Text(
                "BẢO THẮNG BEAUTY ✨",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              backgroundColor: themeColor,
              elevation: 0,
              centerTitle: true,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
      drawer: _buildDrawer(themeColor, isAdmin),
      body: _selectedIndex == 1
          ? _buildAuthorPage(themeColor)
          : _buildHomeContent(themeColor, isAdmin),
    );
  }

  // ================= NỘI DUNG TRANG CHỦ (CHUYÊN MỸ PHẨM) =================
  Widget _buildHomeContent(Color themeColor, bool isAdmin) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. LỜI CHÀO CÁ NHÂN HÓA
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Chào ${widget.name.split(' ').last},",
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const Text(
                  "Tỏa sáng mỗi ngày cùng Bảo Thắng! ✨",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // 2. PHẦN QUẢNG CÁO ĐƯỢC CẬP NHẬT ẢNH MỚI (CHUYÊN SON MÔI)
          _buildAdSlider(themeColor),

          // 3. DANH MỤC DỊCH VỤ LÀM ĐẸP
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Text(
              "Dịch vụ cao cấp",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildServiceGrid(themeColor),

          // 4. BANNER QUẢNG CÁO PHỤ (V.I.P)
          _buildSubBanner(),

          // 5. NÚT TRUY CẬP CỬA HÀNG
          Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TrangBanMakeUp(role: widget.role),
                ),
              ),
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.black87, Colors.pinkAccent],
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_outlined, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      "VÀO CỬA HÀNG MỸ PHẨM",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }

  // --- HÀM TẠO QUẢNG CÁO CHÍNH (ADS) - CẬP NHẬT ẢNH CHO SON MÔI ---
  Widget _buildAdSlider(Color themeColor) {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        children: [
          // ẢNH CẬP NHẬT: Banner cận cảnh, luxurious cho son môi (image_6.png)
          _adCard(
            "BST SON MÔI 2026",
            "Giảm giá 30% khi mua set 3 thỏi",
            "https://www.shutterstock.com/image-photo/beautiful-composition-lipsticks-glitter-christmas-260nw-2685280517.jpg", // Dùng ảnh luxurious cận cảnh son môi
            Colors.redAccent,
          ),
          _adCard(
            "LÀN DA RẠNG RỠ",
            "Tặng mặt nạ dưỡng da cho đơn từ 500k",
            "https://images.unsplash.com/photo-1596462502278-27bfac44221b?q=80&w=500",
            Colors.blueAccent,
          ),
          _adCard(
            "MẮT KHÓI QUYẾN RŨ",
            "Combo Phấn mắt & Mascara chỉ 399k",
            "https://images.unsplash.com/photo-1512496015851-a90fb38ba796?q=80&w=500",
            Colors.purpleAccent,
          ),
        ],
      ),
    );
  }

  // --- CÁC HÀM PHỤ (DRAWER, AUTHOR, AD-CARD...) ---

  Widget _adCard(String title, String sub, String imagePath, Color color) {
    return Container(
      width: 320,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        // SỬA ĐỂ TỰ ĐỘNG CHỌN GIỮA ẢNH MẠNG VÀ ẢNH LOCAL
        image: DecorationImage(
          image: imagePath.startsWith('assets')
              ? AssetImage(imagePath) as ImageProvider
              : NetworkImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              sub,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceGrid(Color themeColor) {
    final services = [
      {'n': 'Trang điểm tiệc', 'i': Icons.brush},
      {'n': 'Soi da miễn phí', 'i': Icons.biotech},
      {'n': 'Tư vấn Makeup', 'i': Icons.auto_awesome},
      {'n': 'Voucher 100k', 'i': Icons.confirmation_number},
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 2.5,
        ),
        itemCount: services.length,
        itemBuilder: (context, i) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(services[i]['i'] as IconData, color: themeColor),
              const SizedBox(width: 8),
              Text(
                services[i]['n'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 25, 20, 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "THÀNH VIÊN V.I.P",
                  style: TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Đăng ký nhận ưu đãi độc quyền.",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
            child: const Text("JOIN", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(Color color, bool isAdmin) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              widget.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(widget.email),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.face_retouching_natural,
                color: Colors.pinkAccent,
                size: 35,
              ),
            ),
            decoration: BoxDecoration(color: color),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text("Trang chủ"),
            onTap: () {
              setState(() => _selectedIndex = 0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: const Text("Tác giả"),
            onTap: () {
              setState(() => _selectedIndex = 1);
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Đăng xuất"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const MyFormDangNhap()),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildAuthorPage(Color themeColor) {
    return Center(
      child: Card(
        elevation: 10,
        margin: const EdgeInsets.all(30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.pinkAccent,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Phan Ngọc Bảo Thắng",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "baothang.media203@gmail.com",
                style: TextStyle(color: Colors.grey),
              ),
              const Text(
                "SĐT: 0795596255",
                style: TextStyle(color: Colors.grey),
              ),
              const Divider(height: 40),
              ElevatedButton(
                onPressed: () => setState(() => _selectedIndex = 0),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text("QUAY LẠI TRANG CHỦ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
