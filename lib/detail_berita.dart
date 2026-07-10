import 'package:flutter/material.dart';

class DetailBerita extends StatelessWidget {
  final dynamic berita;
  const DetailBerita({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Informasi Berita', style: TextStyle(color: Colors.white, fontSize: 15)),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          color: Colors.white,
          elevation: 1,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  berita['title'] ?? 'Judul Tidak Tersedia',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.edit_calendar_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      "Penulis: ${berita['author'] ?? 'Anonim'}",
                      style: const TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0),
                  child: Divider(color: Color(0xFFE0E0E0)),
                ),
                Text(
                  berita['abstract'] ?? 'Konten materi berita tidak ditemukan.',
                  style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}