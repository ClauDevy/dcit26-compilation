import 'package:flutter/material.dart';

import '../models/product.dart';

const Color _green = Color(0xFF246B45);
const Color _lightGreen = Color(0xFFE6F2EA);

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 28, 32, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: _lightGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: _green, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              product.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B3A2A),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: _green,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.description,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
            const SizedBox(height: 22),
            Text(
              'Rating: ${product.rating.toStringAsFixed(1)} / 5',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Product key: ${product.id}',
              style: const TextStyle(fontSize: 11, color: Color(0xFF757575)),
            ),
          ],
        ),
      ),
    );
  }
}