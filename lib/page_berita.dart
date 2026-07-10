import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'detail_berita.dart';

class PageBerita extends StatefulWidget {
  const PageBerita({super.key});

  @override
  State<PageBerita> createState() => _PageBeritaState();
}

class _PageBeritaState extends State<PageBerita> {
  List<dynamic> listBeritaApi = [];
  bool statusLoading = true;

  @override
  void initState() {
    super.initState();
    loadContentBerita();
  }

  // Mengambil data keseluruhan berita dari API Squirro Sport sesuai instruksi soal nomor 4 [cite: 14]
  Future<void> loadContentBerita() async {
    final linkApiUrl = Uri.parse('https://fakenews.squirro.com/news/sport');
    try {
      final response = await http.get(linkApiUrl);
      if (response.statusCode == 200) {
        final decodedMap = json.decode(response.body);
        setState(() {
          if (decodedMap is List) {
            listBeritaApi = decodedMap;
          } else if (decodedMap is Map && decodedMap.containsKey('news')) {
            listBeritaApi = decodedMap['news'];
          } else if (decodedMap is Map && decodedMap.containsKey('articles')) {
            listBeritaApi = decodedMap['articles'];
          } else {
            listBeritaApi = [];
          }
          statusLoading = false;
        });
      } else {
        throw Exception();
      }
    } catch (e) {
      setState(() {
        statusLoading = false;
      });
      // Data cadangan lokal jika browser mengalami pembatasan CORS saat demo luring [cite: 4]
      listBeritaApi = [
        {"title": "Gagal Ambil Data Live API - Masalah CORS Browser", "abstract": "Aplikasi mendeteksi pembatasan CORS pada browser lokal saat pengetesan. Jalankan bypass flag untuk mengaktifkan data asli internet.", "author": "Sistem Aplikasi"},
        {"title": "Berita Olahraga Cadangan Luring Kedua", "abstract": "Isi abstrak deskripsi dummy berita lokal olahraga kedua untuk pengetesan perpindahan halaman detail.", "author": "Redaksi"}
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return statusLoading
        ? const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: listBeritaApi.length,
            itemBuilder: (context, index) {
              final itemData = listBeritaApi[index];
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 5),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  title: Text(
                    itemData['title'] ?? 'Judul Tidak Ada',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      itemData['abstract'] ?? 'Deskripsi kosong...',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Color(0xFF1565C0)),
                  onTap: () {
                    // Aturan soal nomor 5: Ketika item diklik, lempar ke page baru detail berita [cite: 15]
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailBerita(berita: itemData),
                      ),
                    );
                  },
                ),
              );
            },
          );
  }
}