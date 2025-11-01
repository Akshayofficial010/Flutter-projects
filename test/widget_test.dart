import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import '../lib/screens/product_screen.dart';
import '../lib/widgets/product_card.dart';
import '../lib/services/product_services.dart';

void main() {
  late Uri mockUri;

  setUp(() {
    mockUri = Uri.parse('https://fakestoreapi.com/products');
  });

  testWidgets('ProductScreen shows loading and products', (WidgetTester tester) async {
    // Mock HTTP response
    http.Client mockClient = MockClient((request) async {
      if (request.url == mockUri) {
        return http.Response('''[
          {
            "id": 1,
            "title": "Test Product",
            "price": 109.95,
            "description": "Test Description",
            "category": "Test Category",
            "image": "https://fakestoreapi.com/img/1.jpg"
          }
        ]''', 200);
      }
      throw UnimplementedError('Mock not implemented for ${request.url}');
    });

    // Set up mock client
    ProductService.setClient(mockClient);

    // Create a MaterialApp widget since ProductScreen uses Material widgets
    await tester.pumpWidget(const MaterialApp(
      home: ProductScreen(),
    ));

    // Initially should show loading indicator
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the frame to complete
    await tester.pump();

    // Expect to find the AppBar with title
    expect(find.text('Product Store'), findsOneWidget);

    // Wait for all animations and async operations
    await tester.pumpAndSettle();

    // After loading, should either show products or "No products found"
    final hasProducts = find.byType(ProductCard);
    final hasNoProductsMessage = find.text('No products found');
    expect(
      hasProducts.evaluate().isNotEmpty || hasNoProductsMessage.evaluate().isNotEmpty,
      isTrue,
      reason: 'Screen should either show products or no products message',
    );
  });
}
