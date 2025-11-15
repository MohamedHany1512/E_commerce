import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Home/ProductProvider/get_all_products.dart';
import '../Home/widgets/product_card.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final favorites = provider.favorites;

    return Scaffold(
      appBar: AppBar(
  title: const Text(
    "Favourites",
    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,fontSize: 24),
  ),
  centerTitle: true,
  elevation: 0,
  automaticallyImplyLeading: false,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xff99068D),
          Color(0xff88078D),
          Color(0xff4D0A8E),
        ],
      ),
    ),
  ),
),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                "No favourites yet 😢",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3 / 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final product = favorites[index];
                return ProductCard(product: product); // 👈 نفس الكارد بتاعك
              },
            ),
    );
  }
}
