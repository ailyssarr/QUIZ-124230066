import 'package:flutter/material.dart';
import 'package:quiz_124230066/models/food_list.dart';
import 'package:quiz_124230066/pages/detail_page.dart';


class HomePage extends StatefulWidget {
  final String username; 

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Set untuk menyimpan index film yang sudah disimpan (bookmark)
  final Set<int> savedMovies = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GoFood"),
        backgroundColor: Colors.brown, // warna AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tampilkan username dari LoginPage
            Text(
              "Selamat Datang, ${widget.username}!",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            
            Expanded(
              child: ListView.builder(
                itemCount: dummyFoods.length, 
                itemBuilder: (context, index) {
                  return _foodCard(context, dummyFoods[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk menampilkan Card setiap film
  Widget _foodCard(BuildContext context, Food food, int index) {
    // cek apakah film ini sudah disimpan/bookmark
  
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: Colors.black12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        // Gambar poster film
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.network(
            food.image, // url gambar film
            width: 60,
            fit: BoxFit.cover,
          ),
        ),
        // Judul film + price
        title: Text(
          "${food.name} (${food.price})",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // kategori
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(food.category),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 16),
                const SizedBox(width: 4),
                Text("${food.calories}"),
              ],
            ),
          ],
        ),
        // Tombol simpan (bookmark)
        
        // Klik list item → pindah ke halaman detail film
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(food: food),
            ),
          );
        },
      ),
    );
  }
}


