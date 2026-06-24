class FoodItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final String description;
  final String imagePath;
  final double rating;
  final int reviewCount;
  final bool isVeg;
  final bool isBestseller;
  final bool isSpicy;
  final List<String> tags;

  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imagePath,
    this.rating = 4.2,
    this.reviewCount = 120,
    this.isVeg = false,
    this.isBestseller = false,
    this.isSpicy = false,
    this.tags = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'description': description,
      'imagePath': imagePath,
      'rating': rating,
      'reviewCount': reviewCount,
      'isVeg': isVeg,
      'isBestseller': isBestseller,
      'isSpicy': isSpicy,
      'tags': tags,
    };
  }
}
