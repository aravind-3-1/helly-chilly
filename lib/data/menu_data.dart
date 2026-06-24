import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../models/category.dart';

class MenuData {
  static const List<FoodCategory> categories = [
    FoodCategory(
      id: 'shawarma',
      name: 'Shawarma',
      emoji: '🌯',
      color: Color(0xFFFF6B35),
      lightColor: Color(0xFFFFE0D4),
    ),
    FoodCategory(
      id: 'burgers',
      name: 'Burgers',
      emoji: '🍔',
      color: Color(0xFFFFA500),
      lightColor: Color(0xFFFFEDD0),
    ),
    FoodCategory(
      id: 'pizza',
      name: 'Pizza',
      emoji: '🍕',
      color: Color(0xFFE53935),
      lightColor: Color(0xFFFFCDD2),
    ),
    FoodCategory(
      id: 'sandwiches',
      name: 'Sandwiches',
      emoji: '🥪',
      color: Color(0xFFFF8C00),
      lightColor: Color(0xFFFFE4B2),
    ),
    FoodCategory(
      id: 'coffee',
      name: 'Coffee',
      emoji: '☕',
      color: Color(0xFF795548),
      lightColor: Color(0xFFD7CCC8),
    ),
    FoodCategory(
      id: 'shakes',
      name: 'Shakes',
      emoji: '🥤',
      color: Color(0xFF9C27B0),
      lightColor: Color(0xFFE1BEE7),
    ),
    FoodCategory(
      id: 'mocktails',
      name: 'Mocktails',
      emoji: '🍹',
      color: Color(0xFF00BCD4),
      lightColor: Color(0xFFB2EBF2),
    ),
  ];

  static const List<FoodItem> menuItems = [
    // Shawarma
    FoodItem(
      id: 'sw1',
      name: 'Mini Shawarma',
      category: 'shawarma',
      price: 49,
      description:
          'A compact roll packed with tender chicken, fresh veggies, and our signature house sauce. Perfect for a quick bite.',
      imagePath: 'assets/images/mini_shawarma.png',
      rating: 4.3,
      reviewCount: 245,
      isSpicy: true,
      tags: ['Quick Bite', 'Bestseller'],
    ),
    FoodItem(
      id: 'sw2',
      name: 'Basic Shawarma',
      category: 'shawarma',
      price: 99,
      description:
          'Classic Middle-Eastern wrap with juicy marinated chicken, crispy veggies, tangy sauce, and warm pita bread.',
      imagePath: 'assets/images/basic_shawarma.png',
      rating: 4.5,
      reviewCount: 389,
      isBestseller: true,
      tags: ['Must Try'],
    ),
    FoodItem(
      id: 'sw3',
      name: 'Large Chicken Samoli Shawarma',
      category: 'shawarma',
      price: 99,
      description:
          'Our signature Samoli-style shawarma with grilled chicken, loaded with salads and creamy garlic sauce in a large wrap.',
      imagePath: 'assets/images/samoli_shawarma.png',
      rating: 4.6,
      reviewCount: 412,
      isBestseller: true,
      isSpicy: true,
      tags: ['Signature', 'Popular'],
    ),
    FoodItem(
      id: 'sw4',
      name: 'Nuggets Shawarma',
      category: 'shawarma',
      price: 139,
      description:
          'Crispy golden chicken nuggets wrapped in a soft tortilla with fresh lettuce, pickles, and our special sauce.',
      imagePath: 'assets/images/nuggets_shawarma.png',
      rating: 4.4,
      reviewCount: 278,
      tags: ['Crispy', 'Filling'],
    ),
    FoodItem(
      id: 'sw5',
      name: 'Zinger Shawarma',
      category: 'shawarma',
      price: 139,
      description:
          'Our spiciest shawarma yet! Zinger-style chicken with extra jalapeños, hot sauce, and cooling yogurt dressing.',
      imagePath: 'assets/images/zinger_shawarma.png',
      rating: 4.7,
      reviewCount: 521,
      isBestseller: true,
      isSpicy: true,
      tags: ['Spicy', 'Hot Pick'],
    ),

    // Burgers
    FoodItem(
      id: 'bg1',
      name: 'Veg Burger',
      category: 'burgers',
      price: 99,
      description:
          'A hearty veggie patty made from fresh vegetables, topped with cheese, lettuce, tomato, and tangy mayo.',
      imagePath: 'assets/images/veg_burger.png',
      rating: 4.1,
      reviewCount: 156,
      isVeg: true,
      tags: ['Vegetarian', 'Healthy'],
    ),
    FoodItem(
      id: 'bg2',
      name: 'Chicken Burger',
      category: 'burgers',
      price: 149,
      description:
          'Juicy grilled chicken patty with crunchy slaw, melted cheese, pickles, and our secret special sauce.',
      imagePath: 'assets/images/chicken_burger.png',
      rating: 4.5,
      reviewCount: 334,
      isBestseller: true,
      tags: ['Juicy', 'Popular'],
    ),
    FoodItem(
      id: 'bg3',
      name: 'Zinger Burger',
      category: 'burgers',
      price: 179,
      description:
          'Crispy spiced chicken fillet with our fiery zinger sauce, fresh lettuce, and premium cheese slice.',
      imagePath: 'assets/images/zinger_burger.png',
      rating: 4.6,
      reviewCount: 445,
      isBestseller: true,
      isSpicy: true,
      tags: ['Spicy', 'Crispy', 'Hot Favourite'],
    ),

    // Pizza
    FoodItem(
      id: 'pz1',
      name: 'Margherita Pizza',
      category: 'pizza',
      price: 199,
      description:
          'Classic Italian pizza with rich tomato sauce, fresh mozzarella, fragrant basil on a perfectly crispy crust.',
      imagePath: 'assets/images/margherita_pizza.png',
      rating: 4.3,
      reviewCount: 198,
      isVeg: true,
      tags: ['Classic', 'Vegetarian'],
    ),
    FoodItem(
      id: 'pz2',
      name: 'Farmhouse Pizza',
      category: 'pizza',
      price: 249,
      description:
          'Loaded with fresh garden vegetables, olives, and extra cheese on our house-special spiced tomato base.',
      imagePath: 'assets/images/farmhouse_pizza.png',
      rating: 4.4,
      reviewCount: 267,
      isVeg: true,
      isBestseller: true,
      tags: ['Loaded', 'Vegetarian', 'Popular'],
    ),

    // Coffee
    FoodItem(
      id: 'cf1',
      name: 'Cappuccino',
      category: 'coffee',
      price: 129,
      description:
          'Rich espresso topped with thick, creamy steamed milk foam. The perfect pick-me-up for any time of day.',
      imagePath: 'assets/images/cappuccino.png',
      rating: 4.6,
      reviewCount: 312,
      isVeg: true,
      isBestseller: true,
      tags: ['Hot', 'Creamy'],
    ),
    FoodItem(
      id: 'cf2',
      name: 'Cold Coffee',
      category: 'coffee',
      price: 149,
      description:
          'Blended coffee with chilled milk and ice cream, creating a refreshing caffeinated treat with a creamy texture.',
      imagePath: 'assets/images/cold_coffee.png',
      rating: 4.5,
      reviewCount: 289,
      isVeg: true,
      tags: ['Cold', 'Refreshing'],
    ),

    // Shakes
    FoodItem(
      id: 'sh1',
      name: 'Oreo Shake',
      category: 'shakes',
      price: 169,
      description:
          'Creamy vanilla ice cream blended with crushed Oreo cookies, topped with whipped cream and Oreo crumbles.',
      imagePath: 'assets/images/oreo_shake.png',
      rating: 4.7,
      reviewCount: 478,
      isVeg: true,
      isBestseller: true,
      tags: ['Sweet', 'Favourite', 'Indulgent'],
    ),
    FoodItem(
      id: 'sh2',
      name: 'Chocolate Shake',
      category: 'shakes',
      price: 179,
      description:
          'Decadent rich chocolate ice cream blended smooth with chocolate sauce, topped with fresh whipped cream.',
      imagePath: 'assets/images/chocolate_shake.png',
      rating: 4.6,
      reviewCount: 356,
      isVeg: true,
      tags: ['Chocolate', 'Indulgent'],
    ),

    // Mocktails
    FoodItem(
      id: 'mc1',
      name: 'Mojito',
      category: 'mocktails',
      price: 119,
      description:
          'Classic refreshing mocktail with crushed mint, fresh lime juice, sugar syrup, and sparkling soda water.',
      imagePath: 'assets/images/mojito.png',
      rating: 4.4,
      reviewCount: 234,
      isVeg: true,
      tags: ['Refreshing', 'Minty'],
    ),
    FoodItem(
      id: 'mc2',
      name: 'Blue Lagoon',
      category: 'mocktails',
      price: 129,
      description:
          'Stunning electric-blue mocktail with blue curacao syrup, lemon, and sparkling water. A visual treat!',
      imagePath: 'assets/images/blue_lagoon.png',
      rating: 4.5,
      reviewCount: 289,
      isVeg: true,
      isBestseller: true,
      tags: ['Colourful', 'Refreshing', 'Eye-catching'],
    ),
  ];

  static List<FoodItem> getByCategory(String categoryId) {
    return menuItems.where((item) => item.category == categoryId).toList();
  }

  static List<FoodItem> get popularItems {
    return menuItems.where((item) => item.isBestseller).toList();
  }

  static List<FoodItem> search(String query) {
    final q = query.toLowerCase();
    return menuItems
        .where((item) =>
            item.name.toLowerCase().contains(q) ||
            item.category.toLowerCase().contains(q) ||
            item.description.toLowerCase().contains(q))
        .toList();
  }

  static List<Map<String, String>> get banners => [
        {
          'title': '50% OFF on\nFirst Order',
          'subtitle': 'Use code: HELLY50',
          'emoji': '🎉',
        },
        {
          'title': 'Zinger Shawarma\nBack in Town!',
          'subtitle': 'Limited time offer',
          'emoji': '🌯',
        },
        {
          'title': 'Free Delivery\nAbove ₹199',
          'subtitle': 'No minimum on weekends',
          'emoji': '🛵',
        },
        {
          'title': 'New Mocktails\nNow Available',
          'subtitle': 'Blue Lagoon & Mojito',
          'emoji': '🍹',
        },
      ];
}
