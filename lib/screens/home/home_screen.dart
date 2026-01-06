import 'package:flutter/material.dart';
import 'product_grid_view.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF0D47A1), 
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("LION CAMERA STORE", 
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("Hệ thống máy ảnh uy tín số 1 Việt Nam.", 
            style: TextStyle(color: Colors.white70, fontSize: 13)),
          const Divider(color: Colors.white24, height: 30),
          
          const Text("LIÊN HỆ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _footerItem(Icons.phone, "Hotline: 1900 6789"),
          _footerItem(Icons.location_on, "Địa chỉ: Thuận Hóa, TP.Huế"),
          
          const SizedBox(height: 20),
          
          const Text("CHĂM SÓC KHÁCH HÀNG", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("• Chính sách bảo hành", style: TextStyle(color: Colors.white70, fontSize: 13)),
          const Text("• Hướng dẫn mua hàng", style: TextStyle(color: Colors.white70, fontSize: 13)),
          
          const SizedBox(height: 30),
          const Center(
            child: Text("© 2026 Lion Camera. All rights reserved.", 
              style: TextStyle(color: Colors.white38, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _footerItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.orangeAccent, size: 16),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF0D47A1)]),
              ),
              child: Stack(
                children: [
                  Positioned(right: -20, bottom: -20, child: Icon(Icons.camera_enhance, size: 150, color: Colors.white10)),
                  const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Lion Special Offer", style: TextStyle(color: Colors.white70, fontSize: 16)),
                        SizedBox(height: 5),
                        Text("GIẢM GIÁ 30%\nMÁY ẢNH SONY", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Thương hiệu
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Text("Thương hiệu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _brandCircle("Sony", Icons.camera),
                _brandCircle("Canon", Icons.camera_roll),
                _brandCircle("Nikon", Icons.camera_rear),
                _brandCircle("Fujifilm", Icons.camera_front),
                _brandCircle("Leica", Icons.filter_center_focus),
              ],
            ),
          ),

          // Lưới sản phẩm
          const Padding(
            padding: EdgeInsets.all(15),
            child: Text("Khám phá sản phẩm", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          ProductGridView(searchQuery: _searchQuery),

          const SizedBox(height: 20),
          
          // Gắn Footer vào cuối cùng
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _brandCircle(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue.withOpacity(0.1),
            child: Icon(icon, color: const Color(0xFF1A237E)),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildHomeContent(),
      const CartScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        shadowColor: Colors.black26,
        backgroundColor: const Color(0xFF1A237E),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: "Tìm sản phẩm Lion...",
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: _searchQuery.isNotEmpty 
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = "");
                      },
                    ) 
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF1A237E),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: "Giỏ hàng"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Tôi"),
        ],
      ),
    );
  }
}