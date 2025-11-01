import 'package:flutter/material.dart';

import '../services/product_services.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';

class ProductScreen extends StatelessWidget {
	const ProductScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Product Store')),
			body: FutureBuilder<List<Product>>(
				future: ProductService.fetchProducts(),
				builder: (context, snapshot) {
					if (snapshot.connectionState == ConnectionState.waiting) {
						return const Center(child: CircularProgressIndicator());
					} else if (snapshot.hasError) {
						return Center(child: Text('Error: ${snapshot.error}'));
					} else if (!snapshot.hasData || snapshot.data!.isEmpty) {
						return const Center(child: Text('No products found.'));
					}

					final products = snapshot.data!;
					return ListView.builder(
						itemCount: products.length,
						itemBuilder: (context, index) {
							return ProductCard(product: products[index]);
						},
					);
				},
			),
		);
	}
}
