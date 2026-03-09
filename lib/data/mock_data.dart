// ignore: unused_import
import 'package:flutter/material.dart';
import '../models/product.dart';

final List<Product> mockProducts = [
  Product(id: 1, name: 'Fresh Apples', emoji: '🍎', weight: '1 kg', price: 120, oldPrice: 150, badge: 'FRESH', category: 'Fruits'),
  Product(id: 2, name: 'Broccoli', emoji: '🥦', weight: '500 g', price: 60, category: 'Veggies'),
  Product(id: 3, name: 'Banana Bunch', emoji: '🍌', weight: '1 dozen', price: 45, oldPrice: 60, badge: 'SALE', category: 'Fruits'),
  Product(id: 4, name: 'Tomatoes', emoji: '🍅', weight: '500 g', price: 35, category: 'Veggies'),
  Product(id: 5, name: 'Mango Slice', emoji: '🥭', weight: '250 g', price: 89, oldPrice: 110, badge: 'HOT', category: 'Fruits'),
  Product(id: 6, name: 'Potato Chips', emoji: '🥔', weight: '200 g', price: 30, category: 'Snacks'),
  Product(id: 7, name: 'Fresh Milk', emoji: '🥛', weight: '1 L', price: 55, category: 'Dairy'),
  Product(id: 8, name: 'Orange Juice', emoji: '🧃', weight: '500 ml', price: 75, oldPrice: 90, badge: 'NEW', category: 'Drinks'),
];

final List<Category> mockCategories = [
  Category(name: 'Fruits', emoji: '🍎'),
  Category(name: 'Veggies', emoji: '🥦'),
  Category(name: 'Snacks', emoji: '🍿'),
  Category(name: 'Dairy', emoji: '🥛'),
  Category(name: 'Drinks', emoji: '🧃'),
  Category(name: 'Grains', emoji: '🌾'),
  Category(name: 'Bakery', emoji: '🧁'),
];

final List<BannerItem> mockBanners = [
  BannerItem(
    tag: '🌿 Fresh Deal',
    title: 'Fresh Fruits\n& Veggies',
    btnText: 'Shop Now →',
    emoji: '🥦',
    gradientColors: [0xFF2D6A4F, 0xFF52B788],
  ),
  BannerItem(
    tag: '🔥 Hot Offer',
    title: '50% Off\nSnacks Today',
    btnText: 'Grab Now →',
    emoji: '🍿',
    gradientColors: [0xFFF4845F, 0xFFF9A87A],
  ),
  BannerItem(
    tag: '⚡ Limited',
    title: 'Free Delivery\nAbove ₹299',
    btnText: 'Order Now →',
    emoji: '🛵',
    gradientColors: [0xFF6B48FF, 0xFF9B8AFB],
  ),
];
