import 'package:flutter/material.dart';

class PageHome extends StatelessWidget {
  const PageHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Aturan soal nomor 4: Halaman home wajib menampilkan info dari 5 data berita statis [cite: 14]
    final List<Map<String, String>> beritaPopuler = [
      {"judul": "Drama Kemenangan Tipis Tim Garuda di Babak Final", "kategori": "Sepakbola", "waktu": "Baru saja"},
      {"judul": "Persiapan Atlet Renang Menjelang Kejurnas Esok Hari", "kategori": "Renang", "waktu": "30 menit lalu"},
      {"judul": "Rider Muda Indonesia Sukses Mengamankan Poin Penuh", "kategori": "Otomotif", "waktu": "2 jam lalu"},
      {"judul": "Kompetisi Basket Antar Mahasiswa Resmi Bergulir", "kategori": "Basket", "waktu": "4 jam lalu"},
      {"judul": "Pemecahan Rekor Baru pada Sesi Lari Jarak Pendek", "kategori": "Atletik", "waktu": "1 hari lalu"},
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Berita Sorotan Utama",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: beritaPopuler.length,
              itemBuilder: (context, idx) {
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFE3F2FD),
                      child: Text("${idx + 1}", style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
                    ),
                    title: Text(
                      beritaPopuler[idx]['judul']!,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text("${beritaPopuler[idx]['kategori']} • ${beritaPopuler[idx]['waktu']}"),
                    trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.blueGrey),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}