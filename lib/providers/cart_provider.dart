import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addProduct(Product product) {
    final idx = state.indexWhere((ci) => ci.product.id == product.id);
    if (idx >= 0) {
      // Already in cart — bump quantity
      final updated = [...state];
      updated[idx] = updated[idx].copyWith(quantity: updated[idx].quantity + 1);
      state = updated;
    } else {
      state = [...state, CartItem(product: product)];
    }
  }

  void removeProduct(String productId) {
    state = state.where((ci) => ci.product.id != productId).toList();
  }

  void incrementQty(String productId) {
    state = [
      for (final ci in state)
        if (ci.product.id == productId)
          ci.copyWith(quantity: ci.quantity + 1)
        else
          ci,
    ];
  }

  void decrementQty(String productId) {
    state = [
      for (final ci in state)
        if (ci.product.id == productId && ci.quantity > 1)
          ci.copyWith(quantity: ci.quantity - 1)
        else if (ci.product.id == productId && ci.quantity <= 1)
          // keep it at 1; use removeProduct to actually delete
          ci
        else
          ci,
    ];
  }

  void clearCart() => state = [];
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

// Derived providers — cleaner than recomputing in widgets
final cartTotalProvider = Provider<double>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, ci) => sum + ci.lineTotal);
});

final cartItemCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, ci) => sum + ci.quantity);
});
