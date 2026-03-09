import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  final Set<int> cartItemIds;
  final List<Product> allProducts;
  final Function(Product) onRemove;

  const CartScreen({
    super.key,
    required this.cartItemIds,
    required this.allProducts,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final cartProducts =
        allProducts.where((p) => cartItemIds.contains(p.id)).toList();
    final total = cartProducts.fold(0.0, (sum, p) => sum + p.price);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D6A4F),
        title: const Text('My Cart 🛒',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: cartProducts.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🛒', style: TextStyle(fontSize: 80)),
                  SizedBox(height: 16),
                  Text('Cart is empty!',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B1B1B))),
                  SizedBox(height: 8),
                  Text('Add some products to get started',
                      style: TextStyle(color: Color(0xFF6B7280))),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartProducts.length,
                    itemBuilder: (_, i) =>
                        _buildCartItem(context, cartProducts[i]),
                  ),
                ),
                _buildCheckout(total),
              ],
            ),
    );
  }

  Widget _buildCartItem(BuildContext context, Product p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                color: const Color(0xFFF0FFF4),
                borderRadius: BorderRadius.circular(12)),
            child: Center(
                child: Text(p.emoji, style: const TextStyle(fontSize: 32))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 15)),
                Text(p.weight,
                    style: const TextStyle(
                        color: Color(0xFF6B7280), fontSize: 12)),
                const SizedBox(height: 4),
                Text('₹${p.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: Color(0xFF2D6A4F),
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => onRemove(p),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  color: const Color(0xFFFFEEEE),
                  borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.delete_outline,
                  color: Colors.redAccent, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckout(double total) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -4))
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Amount',
                  style: TextStyle(fontSize: 16, color: Color(0xFF6B7280))),
              Text('₹${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2D6A4F))),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D6A4F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Proceed to Checkout →',
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
