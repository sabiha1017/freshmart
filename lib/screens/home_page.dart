import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../models/product.dart';
import '../screens/product_detail_page.dart';

class HomePage extends StatefulWidget {
  final Set<int> cartItems;
  final Set<int> wishlist;
  final Function(Product) onToggleCart;
  final Function(int) onToggleWishlist;

  const HomePage({
    super.key,
    required this.cartItems,
    required this.wishlist,
    required this.onToggleCart,
    required this.onToggleWishlist,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedCategory = 0;
  int _currentBanner = 0;
  final PageController _bannerController = PageController();

  Set<int> get _cartItems => widget.cartItems;
  Set<int> get _wishlist => widget.wishlist;
  Timer? _bannerTimer;

  int _saleSeconds = 2 * 3600 + 45 * 60;
  Timer? _saleTimer;

  static const Color green = Color(0xFF2D6A4F);
  static const Color orange = Color(0xFFF4845F);

  @override
  void initState() {
    super.initState();
    _startBannerTimer();
    _startSaleTimer();
  }

  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      final next = (_currentBanner + 1) % mockBanners.length;
      _bannerController.animateToPage(next,
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }

  void _startSaleTimer() {
    _saleTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_saleSeconds > 0) setState(() => _saleSeconds--);
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _saleTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  String get _saleTimeText {
    final h = _saleSeconds ~/ 3600;
    final m = (_saleSeconds % 3600) ~/ 60;
    final s = _saleSeconds % 60;
    return '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  List<Product> get _filteredProducts {
    if (_selectedCategory == 0) return mockProducts;
    final cat = mockCategories[_selectedCategory - 1].name;
    return mockProducts.where((p) => p.category == cat).toList();
  }

  void _toggleCart(Product p) {
    widget.onToggleCart(p);
    setState(() {});
  }

  void _toggleWishlist(int id) {
    widget.onToggleWishlist(id);
    setState(() {});
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w500)),
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF1B1B1B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.only(bottom: 90, left: 16, right: 16),
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGreeting(),
                    _buildBannerSlider(),
                    _buildCategories(),
                    _buildFlashSale(),
                    _buildProductSection(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: null,
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: green,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFFD8F3DC), size: 16),
              const SizedBox(width: 4),
              const Text('Deliver to ',
                  style: TextStyle(color: Color(0xFFD8F3DC), fontSize: 12)),
              const Text('Hyderabad, TS ▾',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              const Spacer(),
              _iconBtn(Icons.notifications_none, badge: '2'),
              const SizedBox(width: 10),
              _iconBtn(Icons.shopping_cart_outlined,
                  badge: _cartItems.length.toString(),
                  onTap: () =>
                      _showSnack('🛒 ${_cartItems.length} items in cart')),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search fresh groceries...',
                hintStyle: TextStyle(color: Color(0xFFB5B5B5), fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Color(0xFFB5B5B5)),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, {String? badge, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
                color: Colors.white24, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          if (badge != null && badge != '0')
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 16,
                height: 16,
                decoration:
                    const BoxDecoration(color: orange, shape: BoxShape.circle),
                child: Center(
                  child: Text(badge,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Good Morning! 👋',
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1B1B1B))),
          SizedBox(height: 4),
          Text('What would you like to order today?',
              style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildBannerSlider() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        children: [
          SizedBox(
            height: 160,
            child: PageView.builder(
              controller: _bannerController,
              onPageChanged: (i) => setState(() => _currentBanner = i),
              itemCount: mockBanners.length,
              itemBuilder: (_, i) => _buildBannerCard(mockBanners[i]),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              mockBanners.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _currentBanner ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == _currentBanner ? green : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerCard(BannerItem b) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: b.gradientColors.map((c) => Color(c)).toList(),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 16,
            bottom: -8,
            child: Text(b.emoji,
                style: const TextStyle(fontSize: 80, color: Colors.white24)),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(b.tag,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5)),
                  ),
                  const SizedBox(height: 6),
                  Text(b.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          height: 1.2)),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => _showSnack('Opening deals...'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 7),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: Text(b.btnText,
                          style: const TextStyle(
                              color: Color(0xFF1B1B1B),
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final all = [
      Category(name: 'All', emoji: '🛒'),
      ...mockCategories,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                Text('Categories',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1B1B1B))),
                Text('See All',
                    style: TextStyle(
                        color: green,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: all.length,
              itemBuilder: (_, i) {
                final isSelected = i == _selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = i),
                  child: Container(
                    width: 72,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: isSelected ? green : const Color(0xFFEFF7F0),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(all[i].emoji,
                                style: const TextStyle(fontSize: 28)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(all[i].name,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? green
                                    : const Color(0xFF6B7280)),
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlashSale() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFFFFF3CD), Color(0xFFFFE082)]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: const Color(0xFFF4B83F).withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          const Text('⚡', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Flash Sale — Ends in $_saleTimeText',
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF8B5E00))),
              const SizedBox(height: 2),
              const Text('Up to 60% off on selected items',
                  style: TextStyle(fontSize: 12, color: Color(0xFFA07220))),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: Color(0xFF8B5E00)),
        ],
      ),
    );
  }

  Widget _buildProductSection() {
    final products = _filteredProducts;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Popular Products',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1B1B1B))),
              Text('See All',
                  style: TextStyle(
                      color: green, fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          products.isEmpty
              ? Center(
                  child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text('No products found',
                      style: TextStyle(color: Colors.grey.shade500)),
                ))
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: products.length,
                  itemBuilder: (_, i) => _buildProductCard(products[i]),
                ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product p) {
    final inCart = _cartItems.contains(p.id);
    final inWishlist = _wishlist.contains(p.id);

    final List<Color> bgColors = [
      const Color(0xFFFFF5F5),
      const Color(0xFFF0FFF4),
      const Color(0xFFFFFBEB),
      const Color(0xFFF0F4FF),
    ];
    final bg = bgColors[p.id % bgColors.length];

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
      ),
      child: Container(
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
                          Text(p.emoji, style: const TextStyle(fontSize: 60)),
                    ),
                  ),
                  if (p.badge != null)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                            color: orange,
                            borderRadius: BorderRadius.circular(10)),
                        child: Text(p.badge!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5)),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        _toggleWishlist(p.id);
                      },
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
                        child: Center(
                          child: Text(inWishlist ? '❤️' : '🤍',
                              style: const TextStyle(fontSize: 14)),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (p.oldPrice != null)
                            Text('₹${p.oldPrice!.toStringAsFixed(0)}',
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFFB0B0B0),
                                    decoration: TextDecoration.lineThrough)),
                          Text('₹${p.price.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: green)),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.mediumImpact();
                          _toggleCart(p);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                              color: inCart ? orange : green,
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
      ),
    );
  }
}
