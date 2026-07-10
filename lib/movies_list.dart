import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MoviesList extends StatefulWidget {
  const MoviesList({super.key});

  @override
  State<MoviesList> createState() => _MoviesListState();
}

class _MoviesListState extends State<MoviesList> {
  List<dynamic> listMoviesApi = [];
  bool loadingMovies = true;

  @override
  void initState() {
    super.initState();
    loadContentMovies();
  }

  // Aturan soal nomor 6: Mengakses API dan memunculkan data ke file movies_list.dart khusus 
  Future<void> loadContentMovies() async {
    final linkTargetApi = Uri.parse('https://fakenews.squirro.com/news/sport');
    try {
      final response = await http.get(linkTargetApi);
      if (response.statusCode == 200) {
        final jsonResult = json.decode(response.body);
        setState(() {
          if (jsonResult is List) {
            listMoviesApi = jsonResult;
          } else if (jsonResult is Map && jsonResult.containsKey('news')) {
            listMoviesApi = jsonResult['news'];
          } else if (jsonResult is Map && jsonResult.containsKey('articles')) {
            listMoviesApi = jsonResult['articles'];
          } else {
            listMoviesApi = [];
          }
          loadingMovies = false;
        });
      } else {
        throw Exception();
      }
    } catch (e) {
      setState(() {
        loadingMovies = false;
      });
      // Fallback data simulasi film bertema olahraga lokal saat luring
      listMoviesApi = [
        {"title": "Movie Sport 1: Garis Finis Pertama", "abstract": "Kisah nyata perjalanan perjuangan seorang atlet maraton dalam memenangkan mendali emas pertama."},
        {"title": "Movie Sport 2: Sang Legenda Lapangan Hijau", "abstract": "Dokumenter eksklusif di balik taktik dan dedikasi pelatih sepak bola legendaris daerah."}
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies List Page', style: TextStyle(color: Colors.white, fontSize: 16)),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: loadingMovies
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: listMoviesApi.length,
              itemBuilder: (context, index) {
                final movieItem = listMoviesApi[index];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.movie_creation_outlined, color: Color(0xFF1565C0), size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                movieItem['title'] ?? 'Judul Film Sport',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          movieItem['abstract'] ?? 'Sinopsis ringkas film tidak tersedia.',
                          style: const TextStyle(color: Colors.black54, fontSize: 13),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}