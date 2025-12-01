// import 'package:budgetin_app/screen/add/add_income.dart';
import 'package:budgetin_app/screen/add/transaction_page.dart';
import 'package:budgetin_app/screen/home/home.dart';
import 'package:budgetin_app/screen/profile/profile.dart';
import 'package:budgetin_app/screen/statistic/statistic.dart';
import 'package:budgetin_app/screen/wishes/wishes.dart';
import 'package:budgetin_app/screen/statistic/statistic.dart';
import 'package:flutter/material.dart';
// Import semua screen yang akan dinavigasi

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  // Indeks untuk BottomAppBar (FAB tidak masuk hitungan)
  int _currentIndex = 0;

  // List of screens yang ditangani oleh BottomAppBar
  final List<Widget> _screens = [
    const HomeScreen(),
    const StatisticScreen(),
    const TransactionPage(),
    const WishesScreen(), // Tambah WishesScreen di Indeks 2
    const ProfileScreen(), // Geser ProfileScreen ke Indeks 3
  ];

  void _onItemTapped(int index) {
    setState(() {
      // Logic untuk BottomAppBar dengan 4 item:
      // Item ke-0 (Home) dan Item ke-1 (Statistik)
      if (index < 2) {
        _currentIndex = index;
      }
      // Item ke-2 (Wishes) dan ke-3 (Profile) dalam BottomAppBar di sebelah kanan FAB
      else {
        // Karena ada FAB di tengah, kita harus menambah 1 indeks untuk mencapai screen yang benar
        _currentIndex = index + 1;
      }
    });
  }

  void _onAddTapped() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const TransactionPage()),
    );
    // Anda juga bisa menampilkan modal atau sheet di sini.
  }

  @override
  Widget build(BuildContext context) {
    // Tentukan tema warna untuk ikon yang dipilih
    final Color selectedColor = Theme.of(context).colorScheme.primary;
    const Color unselectedColor = Colors.grey;

    return Scaffold(
      body: _screens[_currentIndex],

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddTapped,
        tooltip: 'Tambah',
        elevation: 2.0,
        backgroundColor: Colors.lightBlue.shade300, // Meniru warna FAB di gambar
        child: const Icon(Icons.add, color: Colors.white),
      ),

      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF280080), // Meniru warna latar belakang navbar
        shape: const CircularNotchedRectangle(),
        notchMargin: 6.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            // LEFT SIDE ITEMS: Home & Statistik
            _buildNavItem(Icons.home, 'Home', 0, selectedColor, unselectedColor),
            _buildNavItem(Icons.show_chart, 'Statistic', 1, selectedColor, unselectedColor),

            // Placeholder untuk FAB di tengah
            const SizedBox(width: 20),

            // RIGHT SIDE ITEMS: Wishes & Profile
            // Menggunakan index navigasi 2 (Wishes) untuk _screens[3]
            _buildNavItem(Icons.favorite_border, 'Wishes', 2, selectedColor, unselectedColor),
            // Menggunakan index navigasi 3 (Profile) untuk _screens[4]
            _buildNavItem(Icons.person, 'Profile', 3, selectedColor, unselectedColor),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int screenIndex, Color selectedColor, Color unselectedColor) {
    bool isSelected = _currentIndex == (screenIndex < 2 ? screenIndex : screenIndex + 1);
    return InkWell(
      onTap: () => _onItemTapped(screenIndex),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              icon,
              color: isSelected ? Colors.white : unselectedColor, // Sesuaikan warna ikon
            ),
            Text(
              label,
              style: TextStyle(
                  color: isSelected ? Colors.white : unselectedColor, // Sesuaikan warna teks
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
              ),
            ),
          ],
        ),
      ),
    );
  }
}