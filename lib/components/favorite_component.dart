import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_abizar_8/providers/favorite_provider.dart';
import 'package:flutter_application_abizar_8/pages/favorite_pages.dart'; // Import halaman baru

class FavoriteComponent extends StatelessWidget {
  const FavoriteComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final count = favoriteProvider.favorites.length;

    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          // Tambahkan navigasi ke FavoritePage
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritePage()),
            );
          },
          icon: const Icon(Icons.favorite),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: CircleAvatar(
              radius: 8,
              backgroundColor: Colors.red,
              child: Text(
                '$count',
                // Perkecil ukuran teks agar masuk ke radius 8
                style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }
}