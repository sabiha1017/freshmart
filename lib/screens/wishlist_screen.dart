import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistScreen extends StatelessWidget {
  final Set<int> wishlistIds;
  final List<Product> allProducts;
  final Function(Product) onToggleCart;
  final Set<int> cartItemIds;
  final Function(int) onRemoveWishlist;

  const WishlistScreen({
    super.key,
    required this.wishlistIds,
    required this.allProducts,
    required this.onToggleCart,
    required this.cartItemIds,
    required this.onRemoveWishlist,
  });

  @override
  Widget build(BuildContext context) {
    final wishlistProducts =
        allProducts.where((p) => wishlistIds.contains(p.id)).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D6A4F),
        title: const Text('Wishlist ❤️',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: wishlistProducts.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🤍', style: TextStyle(fontSize: 80)),
                  SizedBox(height: 16),
                  Text('Wishlist is empty!',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B1B1B))),
                  SizedBox(height: 8),
                  Text('Tap ❤️ on products to save them here',
                      style: TextStyle(color: Color(0xFF6B7280))),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemCount: wishlistProducts.length,
              itemBuilder: (_, i) =>
                  _buildWishlistCard(wishlistProducts[i]),
            ),
    );
  }

  Widget _buildWishlistCard(Product p) {
    final inCart = cartItemIds.contains(p.id);
    final List<Color> bgColors = [
      const Color(0xFFFFF5F5),
      const Color(0xFFF0FFF4),
      const Color(0xFFFFFBEB),
      const Color(0xFFF0F4FF),
    ];
    final bg = bgColors[p.id % bgColors.length];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: bg,
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20))),
                  child: Center(
                    child:
                        Text(p.emoji, style: const TextStyle(fontSize: 56)),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => onRemoveWishlist(p.id),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8)
                          ]),
                      child: const Center(
                        child: Text('❤️', style: TextStyle(fontSize: 14)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B1B1B)),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(p.weight,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF6B7280))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('₹${p.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2D6A4F))),
                    GestureDetector(
                      onTap: () => onToggleCart(p),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                            color: inCart
                                ? const Color(0xFFF4845F)
                                : const Color(0xFF2D6A4F),
                            borderRadius: BorderRadius.circular(10)),
                        child: Center(
                          child: Text(inCart ? '✓' : '+',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  height: 1)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
