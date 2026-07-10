import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFE3F2FD),
                child: Icon(Icons.assignment_ind_rounded, size: 45, color: Color(0xFF1565C0)),
              ),
              const SizedBox(height: 15),
              // Aturan soal nomor 4: Wajib menampilkan identitas asli peserta ujian [cite: 14]
              const Text(
                "BUNGA ADELIA",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 4),
              const Text(
                "NIM: 2303311082",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: Divider(height: 1, color: Color(0xFFF0F4F8)),
              ),
              const Text(
                "Program Studi S-1 Informatika", // [cite: 4]
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 2),
              const Text(
                "Universitas Satya Terra Bhinneka", // [cite: 2]
                style: TextStyle(fontSize: 12, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}