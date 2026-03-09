import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D6A4F),
        title: const Text('Profile 👤',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              color: const Color(0xFF2D6A4F),
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Center(
                        child: Text('👤', style: TextStyle(fontSize: 40))),
                  ),
                  const SizedBox(height: 12),
                  const Text('Ravi Kumar',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  const Text('ravi@example.com',
                      style: TextStyle(
                          color: Color(0xFFD8F3DC), fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _statCard('12', 'Orders'),
                  const SizedBox(width: 12),
                  _statCard('5', 'Wishlist'),
                  const SizedBox(width: 12),
                  _statCard('3', 'Reviews'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu items
            _menuSection('Account', [
              _menuItem(Icons.person_outline, 'Edit Profile'),
              _menuItem(Icons.location_on_outlined, 'My Addresses'),
              _menuItem(Icons.payment_outlined, 'Payment Methods'),
            ]),

            const SizedBox(height: 12),

            _menuSection('Orders', [
              _menuItem(Icons.shopping_bag_outlined, 'My Orders'),
              _menuItem(Icons.history, 'Order History'),
              _menuItem(Icons.star_border, 'My Reviews'),
            ]),

            const SizedBox(height: 12),

            _menuSection('Settings', [
              _menuItem(Icons.notifications_outlined, 'Notifications'),
              _menuItem(Icons.lock_outline, 'Privacy & Security'),
              _menuItem(Icons.help_outline, 'Help & Support'),
              _menuItem(Icons.logout, 'Logout', isRed: true),
            ]),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ]),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2D6A4F))),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFF6B7280))),
          ],
        ),
      ),
    );
  }

  Widget _menuSection(String title, List<Widget> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6B7280),
                  letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ]),
            child: Column(children: items),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, {bool isRed = false}) {
    return ListTile(
      leading: Icon(icon,
          color: isRed ? Colors.redAccent : const Color(0xFF2D6A4F),
          size: 22),
      title: Text(label,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isRed ? Colors.redAccent : const Color(0xFF1B1B1B))),
      trailing: isRed
          ? null
          : const Icon(Icons.chevron_right,
              color: Color(0xFFC5C5C5), size: 20),
      onTap: () {},
    );
  }
}
