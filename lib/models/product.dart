class Product {
  final int id;
  final String name;
  final String emoji;
  final String weight;
  final double price;
  final double? oldPrice;
  final String? badge;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.emoji,
    required this.weight,
    required this.price,
    this.oldPrice,
    this.badge,
    required this.category,
  });
}

class Category {
  final String name;
  final String emoji;

  Category({required this.name, required this.emoji});
}

class BannerItem {
  final String tag;
  final String title;
  final String btnText;
  final String emoji;
  final List<int> gradientColors;

  BannerItem({
    required this.tag,
    required this.title,
    required this.btnText,
    required this.emoji,
    required this.gradientColors,
  });
}
