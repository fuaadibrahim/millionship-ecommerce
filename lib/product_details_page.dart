import 'package:flutter/material.dart';
import 'package:million_ship/Model/product_get_model.dart';

class ProductDetailsPage extends StatelessWidget {
  final  product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    // Safe image list fallback
    final List<String> imageList =
        product.images.isNotEmpty
            ? product.images
            : (product.thumbnail.isNotEmpty
                ? [product.thumbnail]
                : []);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: const Color(0xFF6B5744),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================== PRODUCT IMAGES ==================
            SizedBox(
              height: 300,
              child: imageList.isNotEmpty
                  ? PageView.builder(
                      itemCount: imageList.length,
                      itemBuilder: (context, index) {
                        return Image.network(
                          imageList[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          loadingBuilder:
                              (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              size: 80,
                            ),
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Icon(
                        Icons.image,
                        size: 100,
                        color: Colors.grey,
                      ),
                    ),
            ),

            const SizedBox(height: 16),

            // ================== TITLE ==================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ================== PRICE ==================
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                '₹${product.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),

            // ================== RATING ==================
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(product.rating.toStringAsFixed(1)),
                ],
              ),
            ),

            const Divider(
              height: 24,
              thickness: 1,
              indent: 16,
              endIndent: 16,
            ),

            // ================== DESCRIPTION ==================
            if (product.description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  product.description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // ================== EXTRA INFO ==================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Category', product.category),
                  _infoRow('Brand', product.brand),
                  _infoRow('Stock', product.stock.toString()),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================== ADD TO CART ==================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 18),
                  ),
                  onPressed: () {
                    // TODO: Add to cart provider logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B5744),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
