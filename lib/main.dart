import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_page.dart';
import 'screens/cart_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'models/product.dart';
import 'data/mock_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFF2D6A4F),
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const FreshMartApp());
}

class FreshMartApp extends StatelessWidget {
  const FreshMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FreshMart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D6A4F)),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;
  final Set<int> _cartItems = {};
  final Set<int> _wishlist = {};

  void _toggleCart(Product p) {
    setState(() {
      if (_cartItems.contains(p.id)) {
        _cartItems.remove(p.id);
      } else {
        _cartItems.add(p.id);
      }
    });
  }

  void _toggleWishlist(int id) {
    setState(() {
      if (_wishlist.contains(id)) {
        _wishlist.remove(id);
      } else {
        _wishlist.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomePage(
        cartItems: _cartItems,
        wishlist: _wishlist,
        onToggleCart: _toggleCart,
        onToggleWishlist: _toggleWishlist,
      ),
      SearchScreen(cartItemIds: _cartItems, onToggleCart: _toggleCart),
      CartScreen(cartItemIds: _cartItems, allProducts: mockProducts, onRemove: _toggleCart),
      WishlistScreen(
        wishlistIds: _wishlist,
        allProducts: mockProducts,
        onToggleCart: _toggleCart,
        cartItemIds: _cartItems,
        onRemoveWishlist: _toggleWishlist,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final labels = ['Home', 'Search', 'Cart', 'Wishlist', 'Profile'];
    final icons = [
      Icons.home_rounded,
      Icons.search_rounded,
      Icons.shopping_cart_rounded,
      Icons.favorite_rounded,
      Icons.person_rounded,
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -4))
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(5, (i) {
              final isActive = i == _selectedIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icons[i],
                            color: isActive ? const Color(0xFF2D6A4F) : const Color(0xFFC5C5C5),
                            size: 24),
                        const SizedBox(height: 4),
                        Text(labels[i],
                            style: TextStyle(
                                fontSize: 10,
                                color: isActive ? const Color(0xFF2D6A4F) : const Color(0xFFC5C5C5),
                                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500)),
                      ],
                    ),
                    if (i == 2 && _cartItems.isNotEmpty)
                      Positioned(
                        top: -4, right: -8,
                        child: Container(
                          width: 16, height: 16,
                          decoration: const BoxDecoration(color: Color(0xFFF4845F), shape: BoxShape.circle),
                          child: Center(child: Text(_cartItems.length.toString(),
                              style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700))),
                        ),
                      ),
                    if (i == 3 && _wishlist.isNotEmpty)
                      Positioned(
                        top: -4, right: -8,
                        child: Container(
                          width: 16, height: 16,
                          decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                          child: Center(child: Text(_wishlist.length.toString(),
                              style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700))),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
