import 'package:flutter/material.dart';

// Tambahkan import untuk halaman add_wishes.dart
// Pastikan file add_wishes.dart ada di direktori yang sama atau sesuaikan path-nya
import 'add_wishes.dart';

class WishesScreen extends StatelessWidget {
  const WishesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "WISHES",
          style: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // Gunakan CrossAxisAlignment.stretch agar tombol mengambil lebar penuh
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Wish Card
            _buildWishCard(
              title: "Labuan Bajo",
              // Ganti dengan path gambar yang benar di proyek Anda.
              // Jika Anda tidak memiliki aset ini, errorBuilder akan menampilkan placeholder.
              imageAsset: "assets/images/labuanBajo.jpeg",
              saved: 14000000,
              percentage: 80,
            ),

            const SizedBox(height: 24), // Spasi di bawah card

            // 2. Tombol Add berwarna hijau (diubah label menjadi "add" sesuai permintaan)
            ElevatedButton.icon(
              onPressed: () {
                // Navigasi ke halaman AddWishesScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddWishesScreen()),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                "add", // Diubah dari "klik" menjadi "add"
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Warna latar belakang hijau
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15), // Rounded corner
                ),
                elevation: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk menampilkan Wish Card
  Widget _buildWishCard({
    required String title,
    required String imageAsset,
    required int saved,
    required int percentage,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.pink.shade300,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan title dan menu icon
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Icon(
                  Icons.more_horiz,
                  color: Colors.grey.shade700,
                  size: 30,
                ),
              ],
            ),
          ),

          // Image dari assets (Landscape: 330 x 90)
          Center(
            child: Container(
              // Lebar disesuaikan agar responsif di dalam padding 16.0
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  imageAsset,
                  // Menggunakan double.infinity untuk menyesuaikan lebar container induk
                  width: double.infinity,
                  height: 150, // Tinggi yang lebih proporsional
                  fit: BoxFit.cover,
                  // Error builder untuk menampilkan placeholder jika gambar tidak ditemukan
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported,
                              size: 40,
                              color: Colors.grey,
                            ),
                            Text("Gambar tidak ditemukan", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Save amount dan percentage
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Terkumpul : Rp ${_formatNumber(saved)}",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "$percentage %",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Progress bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: percentage / 100,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
                minHeight: 12,
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // Helper function untuk format angka
  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
    );
  }
}