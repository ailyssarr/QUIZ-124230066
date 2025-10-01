import 'package:flutter/material.dart';
import 'package:quiz_124230066/models/food_list.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final Food food;
  
  const DetailPage({super.key, required this.food});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Tidak bisa buka $url"); // error kalau gagal
    }
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Foods Details"),
        backgroundColor: Colors.brown, // warna AppBar
      ),
      body: SingleChildScrollView( // biar bisa discroll kalau konten panjang
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster film
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                food.image, // ambil URL gambar dari model
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Judul + tahun
            Text(
              "${food.name} (${food.price})",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Sutradara
            Text(
              "Resep ${food.ingredients}",
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),

            // Sinopsis
            Text(
              food.description,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 12),

            // Genre
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: "Category: ",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: food.category),
                ],
              ),
            ),
            const SizedBox(height: 6),
            // Tombol untuk buka link Wikipedia
            SizedBox(
              width: double.infinity, // full width
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  _launchURL(food.recipeUrl); // buka link dari model
                },
                child: const Text(
                  "Resep here",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
