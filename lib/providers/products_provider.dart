import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_products.dart';
import '../models/product.dart';

final allProductsProvider = Provider<List<Product>>((_) => mockProducts);

final categoriesProvider = Provider<List<String>>((ref) {
  final products = ref.watch(allProductsProvider);
  final cats = products.map((p) => p.category).toSet().toList();
  cats.sort();
  return ['All', ...cats];
});

/// Currently selected category tab
final selectedCategoryProvider = StateProvider<String>((_) => 'All');

/// Search query entered by the user
final searchQueryProvider = StateProvider<String>((_) => '');

/// Filtered product list based on category + search
final filteredProductsProvider = Provider<List<Product>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  var products = ref.watch(allProductsProvider);

  if (category != 'All') {
    products = products.where((p) => p.category == category).toList();
  }

  if (query.isNotEmpty) {
    products = products.where((p) {
      return p.name.toLowerCase().contains(query) ||
          p.description.toLowerCase().contains(query);
    }).toList();
  }

  return products;
});
