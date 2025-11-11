import 'package:flutter/material.dart';

// Used for displaying a product in a grid or list view.
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  final String imageUrl;
  // ✨ FIX: Add the onTap callback
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
    // ✨ FIX: Require the onTap callback in the constructor
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // ✨ FIX: Wrap the Card with InkWell to make it tappable
    return InkWell(
      onTap: onTap, // Pass the required callback to InkWell
      borderRadius: BorderRadius.circular(12.0), // Match the Card's shape
      child: Card(
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The Image Section
            Expanded(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,

                // Show a loading spinner
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },

                // Show an error icon
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.broken_image, size: 40, color: Colors.redAccent),
                  );
                },
              ),
            ),

            // The Text Details Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    productName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Price
                  Text(
                    '₱${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}