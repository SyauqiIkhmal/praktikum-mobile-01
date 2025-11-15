import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil ukuran layar
    final screenWidth = MediaQuery.of(context).size.width;

    // Tentukan lebar maksimum konten agar tidak terlalu melebar di desktop
    final isDesktop = screenWidth > 800;
    final contentWidth = isDesktop ? 600.0 : screenWidth * 0.9;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: contentWidth),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),

                    // Foto profil dengan bayangan
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.shade100,
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 70,
                        backgroundImage: AssetImage('assets/img/syauqi.jpg'),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Nama
                    const Text(
                      "Syauqi Nur Ikhmal",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // NPM
                    const Text(
                      "NPM: 2310010449",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 12),
                    const Text(
                      "Mahasiswa Teknik Informatika",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      "Universitas Islam Kalimantan Muhammad Arsyad Al Banjari",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),

                    const SizedBox(height: 30),

                    // Card Tentang Saya
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      color: Colors.white,
                      shadowColor: Colors.blue.shade100,
                      child: Padding(
                        padding: EdgeInsets.all(isDesktop ? 30 : 20),
                        child: Column(
                          children: const [
                            Text(
                              "Tentang Saya",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.blueAccent,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              "Halo! Saya Syauqi Nur Ikhmal, mahasiswa Teknik Informatika yang memiliki minat "
                              "dalam pengembangan aplikasi mobile, dan desain antarmuka. "
                              "Saya suka mempelajari hal hal baru, dan mudah beradaptasi dengan teknologi terkini. ",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 15, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Tombol kontak
                    SizedBox(
                      width: isDesktop ? 250 : double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fitur kontak belum tersedia.'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.email_outlined, size: 20),
                        label: const Text(
                          "Hubungi Saya",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
