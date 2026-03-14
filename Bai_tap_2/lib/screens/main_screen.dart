import 'package:flutter/material.dart';
import 'gioi_thieu_screen.dart';
import 'co_so_vc_screen.dart';

const Color kBlue = Color(0xFF1a3a6b);

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final List<Widget> _pages = const [
    GioiThieuScreen(),
    CoSoVCScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ══ AppBar ══
      appBar: AppBar(
        backgroundColor: kBlue,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: Text('HUIT',
                  style: TextStyle(
                    color: kBlue,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Trường Đại học',
                    style: TextStyle(color: Colors.white70, fontSize: 10)),
                Text('Công Thương TP. Hồ Chí Minh',
                    style: TextStyle(color: Colors.white, fontSize: 12,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      // ══ Body ══
      body: _pages[_index],

      // ══ BottomNavigationBar ══
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: kBlue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Giới thiệu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business_outlined),
            activeIcon: Icon(Icons.business),
            label: 'Cơ sở VC',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            activeIcon: Icon(Icons.school),
            label: 'Đào tạo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_outlined),
            activeIcon: Icon(Icons.phone),
            label: 'Liên hệ',
          ),
        ],
      ),
    );
  }
}