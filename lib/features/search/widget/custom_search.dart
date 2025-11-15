import 'package:ecommerce2/features/search/provider/search_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SearchProvider>(context);

    return Container(
      margin: const EdgeInsets.all(25),
      child: Column(
        children: [
          // 🔍 Input
          TextField(
            cursorColor: Colors.grey,
            onChanged: (value) => provider.searchProducts(value),
            decoration: InputDecoration(
              fillColor: Colors.grey[200],
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              hintText: 'Search products...',
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 18),
              prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
            ),
          ),

          const SizedBox(height: 20),

          // 🌀 تحميل أو نتائج
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.results.isEmpty
                    ? const Center(child: Text("Type to search products 🔍"))
                    : ListView.builder(
                        itemCount: provider.results.length,
                        itemBuilder: (context, index) {
                          final product = provider.results[index];
                          return ListTile(
                            leading: Image.network(product.image, width: 50),
                            title: Text(product.name),
                            subtitle: Text("\$${product.price}"),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
