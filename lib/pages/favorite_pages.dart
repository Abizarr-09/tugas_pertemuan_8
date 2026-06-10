import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_abizar_8/providers/favorite_provider.dart';
import 'package:flutter_application_abizar_8/components/product_card_component.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final favItems = favoriteProvider.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Favorit Saya")),
      body: favItems.isEmpty
          ? const Center(child: Text("Belum ada produk favorit"))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: favItems.length,
              itemBuilder: (context, index) {
                return ProductCardComponent(product: favItems[index]);
              },
            ),
    );
  }
}