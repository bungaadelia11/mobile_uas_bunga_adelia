import 'package:flutter/material.dart';
import 'page_home.dart';
import 'page_berita.dart';
import 'page_profil.dart';
import 'movies_list.dart'; // 

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int indexHalaman = 0;

  // Aturan soal nomor 3: Item bottom navigation wajib berisi [Home, Berita, Profil] 
  final List<Widget> menuHalaman = [
    const PageHome(),
    const PageBerita(),
    const PageProfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Sport UAS', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1565C0),
        centerTitle: true,
        // Tombol aksi di AppBar atas untuk memanggil halaman movies_list.dart sesuai soal nomor 6 
        actions: [
          IconButton(
            icon: const Icon(Icons.video_collection_rounded, color: Colors.white),
            tooltip: 'Buka Movies List',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MoviesList()),
              );
            },
          ),
        ],
      ),
      body: menuHalaman[indexHalaman],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexHalaman,
        onTap: (nilaiBaru) {
          setState(() {
            indexHalaman = nilaiBaru;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF1565C0),
        unselectedItemColor: Colors.blueGrey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper_outlined),
            activeIcon: Icon(Icons.newspaper),
            label: 'Berita',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}