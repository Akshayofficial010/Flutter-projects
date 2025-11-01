import 'package:flutter/material.dart';

import '../models/product_model.dart';

class ProductCard extends StatelessWidget {
	final Product product;

	const ProductCard({super.key, required this.product});

	@override
	Widget build(BuildContext context) {
		return Card(
			margin: const EdgeInsets.all(12),
			elevation: 4,
			shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
								// Network image with loading and error placeholders
								Image.network(
									product.image,
									height: 200,
									width: double.infinity,
									fit: BoxFit.contain,
									loadingBuilder: (context, child, loadingProgress) {
										if (loadingProgress == null) return child;
										return const SizedBox(
											height: 200,
											child: Center(child: CircularProgressIndicator()),
										);
									},
									errorBuilder: (context, error, stackTrace) {
										return const SizedBox(
											height: 200,
											child: Center(child: Icon(Icons.broken_image, size: 48, color: Colors.grey)),
										);
									},
								),
					Padding(
						padding: const EdgeInsets.all(12.0),
						child: Text(
							product.title,
							style: const TextStyle(fontWeight: FontWeight.bold),
						),
					),
					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 12.0),
						child: Text(
							'\$${product.price.toStringAsFixed(2)}',
							style: const TextStyle(color: Colors.green, fontSize: 16),
						),
					),
					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
						child: Text(
							'Category: ${product.category}',
							style: const TextStyle(color: Colors.grey),
						),
					),
				],
			),
		);
	}
}