import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/mock_data.dart';
import 'product_detail_page.dart';

class SearchScreen extends StatefulWidget {
  final Set<int> cartItemIds;
  final Function(Product) onToggleCart;

  const SearchScreen({
    super.key,
    required this.cartItemIds,
    required this.onToggleCart,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  List<Product> _results = [];

  void _search(String q) {
    setState(() {
      _query = q;
      _results = q.isEmpty
          ? []
          : mockProducts
              .where((p) =>
                  p.name.toLowerCase().contains(q.toLowerCase()) ||
                  p.category.toLowerCase().contains(q.toLowerCase()))
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D6A4F),
        title: const Text('Search 🔍',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF2D6A4F),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14)),
              child: TextField(
                autofocus: true,
                onChanged: _search,
                decoration: const InputDecoration(
                  hintText: 'Search products...',
                  hintStyle:
                      TextStyle(color: Color(0xFFB5B5B5), fontSize: 14),
                  prefixIcon:
                      Icon(Icons.search, color: Color(0xFFB5B5B5)),
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _query.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('🔍', style: TextStyle(fontSize: 64)),
                        SizedBox(height: 12),
                        Text('Search for fruits, veggies, snacks...',
                            style: TextStyle(color: Color(0xFF6B7280))),
                      ],
                    ),
                  )
                : _results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('😔',
                                style: TextStyle(fontSize: 64)),
                            const SizedBox(height: 12),
                            Text('No results for "$_query"',
                                style: const TextStyle(
                                    color: Color(0xFF6B7280))),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _results.length,
                        itemBuilder: (_, i) =>
                            _buildSearchResult(_results[i]),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResult(Product p) {
    final inCart = widget.cartItemIds.contains(p.id);
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ProductDetailPage(product: p))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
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
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                  color: const Color(0xFFF0FFF4),
                  borderRadius: BorderRadius.circular(12)),
              child: Center(
                  child:
                      Text(p.emoji, style: const TextStyle(fontSize: 30))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15)),
                  Text('${p.category} • ${p.weight}',
                      style: const TextStyle(
                          color: Color(0xFF6B7280), fontSize: 12)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${p.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: Color(0xFF2D6A4F),
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () => widget.onToggleCart(p),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                        color: inCart
                            ? const Color(0xFFF4845F)
                            : const Color(0xFF2D6A4F),
                        borderRadius: BorderRadius.circular(8)),
                    child: Center(
                      child: Text(inCart ? '✓' : '+',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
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
    );
  }
}
