import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../widgets/glass_container.dart';
import 'checkout_screen.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final subtotal = ref.watch(cartTotalProvider);
    final tax = subtotal * 0.0875; // ~8.75% sales tax
    final total = subtotal + tax;

    return Scaffold(
      backgroundColor: const Color(0xFF050510),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a0533), Color(0xFF0d0d2b), Color(0xFF050510)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context, cartItems.length),
              Expanded(
                child: cartItems.isEmpty
                    ? _emptyState()
                    : _buildItemsList(ref, cartItems),
              ),
              if (cartItems.isNotEmpty)
                _buildCheckoutPanel(context, ref, subtotal, tax, total),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int itemCount) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const SizedBox(width: 4),
          const Text(
            'Your Cart',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          if (itemCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$itemCount ${itemCount == 1 ? "item" : "items"}',
                style: TextStyle(
                    color: Colors.purpleAccent.shade100, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_bag_outlined,
              size: 72, color: Colors.white.withValues(alpha: 0.15)),
          const SizedBox(height: 16),
          const Text(
            'Your cart is empty',
            style: TextStyle(color: Colors.white38, fontSize: 18),
          ),
          const SizedBox(height: 6),
          const Text(
            'Go find something you love!',
            style: TextStyle(color: Colors.white24, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList(WidgetRef ref, List<CartItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final ci = items[i];
        return Dismissible(
          key: ValueKey(ci.product.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) =>
              ref.read(cartProvider.notifier).removeProduct(ci.product.id),
          background: Container(
            alignment: Alignment.centerRight,
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.only(right: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.red.withValues(alpha: 0.25),
            ),
            child: const Icon(Icons.delete_outline, color: Colors.redAccent),
          ),
          child: _CartItemTile(cartItem: ci),
        );
      },
    );
  }

  Widget _buildCheckoutPanel(BuildContext context, WidgetRef ref,
      double subtotal, double tax, double total) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.45),
            border: Border(
                top: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _priceLine('Subtotal', subtotal),
              const SizedBox(height: 6),
              _priceLine('Tax (8.75%)', tax),
              Divider(color: Colors.white.withValues(alpha: 0.1), height: 24),
              _priceLine('Total', total, bold: true),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(cartProvider.notifier).clearCart();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => CheckoutScreen(total: total)),
                    );
                  },
                  icon: const Icon(Icons.lock_outlined, size: 18),
                  label: const Text('Pay with Stripe',
                      style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF635BFF), // Stripe indigo
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceLine(String label, double amount, {bool bold = false}) {
    final formatted = '\$${amount.toStringAsFixed(2)}';
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              color: bold ? Colors.white : Colors.white54,
              fontSize: bold ? 17 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            )),
        Text(formatted,
            style: TextStyle(
              color: bold ? Colors.white : Colors.white54,
              fontSize: bold ? 17 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            )),
      ],
    );
  }
}

// Extracted as a separate stateless widget so each tile rebuilds independently
class _CartItemTile extends ConsumerWidget {
  final CartItem cartItem;
  const _CartItemTile({required this.cartItem});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = cartItem.product;

    return GlassContainer(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      borderRadius: 16,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: p.imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(p.formattedPrice,
                    style: TextStyle(
                        color: Colors.purpleAccent.shade100, fontSize: 14)),
              ],
            ),
          ),

          // Qty controls
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white.withValues(alpha: 0.07),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _qtyBtn(Icons.remove, () {
                  if (cartItem.quantity > 1) {
                    ref.read(cartProvider.notifier).decrementQty(p.id);
                  }
                }),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text('${cartItem.quantity}',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                _qtyBtn(Icons.add, () {
                  ref.read(cartProvider.notifier).incrementQty(p.id);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 16, color: Colors.white70),
      ),
    );
  }
}
