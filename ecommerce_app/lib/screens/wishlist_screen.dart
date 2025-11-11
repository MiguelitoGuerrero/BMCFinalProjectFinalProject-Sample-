import 'package:ecommerce_app/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/providers/wishlist_provider.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>().items;
    final entries = wishlist.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
      ),
      body: entries.isEmpty
          ? const Center(child: Text('Your wishlist is empty.'))
          : GridView.builder(
              padding: const EdgeInsets.all(10.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3 / 4,
              ),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final productId = entries[index].key;
                final productData = entries[index].value;
                return Selector<WishlistProvider, bool>(
                  selector: (_, p) => p.isInWishlist(productId),
                  builder: (context, isFav, _) {
                    return ProductCard(
                      productName: productData['name'],
                      price: (productData['price'] as num).toDouble(),
                      imageUrl: productData['imageUrl'],
                      isFavorite: isFav,
                      onToggleFavorite: () => context
                          .read<WishlistProvider>()
                          .toggleWishlist(productId, productData),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              productData: productData,
                              productId: productId,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
    );
  }
}


