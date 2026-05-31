import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TugasAktivitasScreen(),
    );
  }
}

class TugasAktivitasScreen extends StatefulWidget {
  const TugasAktivitasScreen({super.key});

  @override
  State<TugasAktivitasScreen> createState() => _TugasAktivitasScreenState();
}

class _TugasAktivitasScreenState extends State<TugasAktivitasScreen> {
  int _selectedIndex = 0;

  void _goToBuku() {
    setState(() {
      _selectedIndex = 1;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      ScreenHome(onCategoryTapped: _goToBuku),
      const ScreenBuku(),
      const ScreenProfile(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      body: Center(
        child: Container(
          width: 400,
          height: 800,
          margin: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: const Color(0xFF1F2937), width: 12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: pages[_selectedIndex],
            ),
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: const Color(0xFF1E293B),
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey,
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home, size: 30),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.book, size: 30),
                  label: 'Buku',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline, size: 30),
                  label: 'Profil',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ScreenHome extends StatelessWidget {
  final VoidCallback onCategoryTapped;

  const ScreenHome({super.key, required this.onCategoryTapped});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              children: [
                Text(
                  "Ruang Baca Digital:",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Pinjam & Baca Buku Secara Gratis",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          _tombolKategori("Fiksi & Novel"),
          _tombolKategori("Teknologi & IT"),
          _tombolKategori("Sains & Matematika"),
          _tombolKategori("Sejarah Dunia"),
        ],
      ),
    );
  }

  Widget _tombolKategori(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        height: 55,
        child: OutlinedButton(
          onPressed: onCategoryTapped,
          style: OutlinedButton.styleFrom(
            backgroundColor: const Color(0xFFF8F9FA),
            side: const BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF111827),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class ScreenBuku extends StatelessWidget {
  const ScreenBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 240,
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ]
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  "assets/images/hujan.png",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFE5E7EB),
                    child: const Center(child: Icon(Icons.book, size: 60, color: Colors.grey)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            "Hujan",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            "Tere Liye",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4B5563),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Novel fiksi ilmiah bertema persahabatan, cinta, dan melupakan, berlatar masa depan setelah bencana besar.",
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF4B5563),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildTag("320 Hal"),
              const SizedBox(width: 10),
              _buildTag("Bahasa Indo"),
            ],
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => tampilkanDialogKonfirmasi(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E293B),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text(
                "Pinjam Buku",
                style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
      ),
    );
  }
}

class ScreenProfile extends StatelessWidget {
  const ScreenProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -200,
          left: -100,
          right: -100,
          child: Container(
            height: 380,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F1FC),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: -200,
          left: -100,
          right: -100,
          child: Container(
            height: 380,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F1FC),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Profile",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'serif',
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const CircleAvatar(
                radius: 45,
                backgroundColor: Color(0xFFF8F9FA),
                child: Icon(
                  Icons.person_outline,
                  size: 50,
                  color: Colors.blue,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                  _buildProfileRow(Icons.person_outline, "PAB 2025"),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                  _buildProfileRow(Icons.phone_in_talk_outlined, "146210012345"),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                  _buildProfileRow(null, "pab2023@gmail.com"),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                  _buildProfileRow(Icons.location_on_outlined, "Surabaya"),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                  _buildProfileRow(Icons.camera_alt_outlined, "pab2023"),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileRow(IconData? icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      child: Row(
        children: [
          if (icon != null)
            Icon(icon, color: Colors.blue, size: 28)
          else
            const SizedBox(width: 28),
          const SizedBox(width: 30),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontFamily: 'serif',
              letterSpacing: 0.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

void tampilkanDialogKonfirmasi(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.menu_book, size: 45, color: Color(0xFF374151)),
              const SizedBox(height: 15),
              const Text(
                "Konfirmasi Pinjam",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827)
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "Apakah Anda yakin ingin meminjam\nbuku ini?\nBatas waktu: 7 Hari.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF4B5563),
                  height: 1.4
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          "Batal",
                          style: TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Buku berhasil dipinjam!")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E293B),
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          "Ok",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}