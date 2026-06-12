import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../model/model.dart';


class MockData {
  static const double monthlySpend = 4287.56;
  static const double lastMonthSpend = 3841.20;
  static double get percentChange =>
      ((monthlySpend - lastMonthSpend) / lastMonthSpend) * 100;

  static const List<Category> categories = [
    Category(
      name: 'All',
      icon: Icons.grid_view_rounded,
      amount: 4287.56,
      budget: 5000,
      color: AppTheme.accentMint,
    ),
    Category(
      name: 'Food',
      icon: Icons.restaurant_rounded,
      amount: 892.40,
      budget: 1000,
      color: Color(0xFFFF9A5C),
    ),
    Category(
      name: 'Travel',
      icon: Icons.flight_rounded,
      amount: 1240.00,
      budget: 1500,
      color: Color(0xFF7B8FFF),
    ),
    Category(
      name: 'Shopping',
      icon: Icons.shopping_bag_rounded,
      amount: 673.15,
      budget: 800,
      color: Color(0xFFFF6B9D),
    ),
    Category(
      name: 'Health',
      icon: Icons.favorite_rounded,
      amount: 320.80,
      budget: 400,
      color: Color(0xFF4ECDC4),
    ),
    Category(
      name: 'Bills',
      icon: Icons.receipt_long_rounded,
      amount: 845.21,
      budget: 900,
      color: Color(0xFFFFBF47),
    ),
    Category(
      name: 'Transport',
      icon: Icons.directions_car_rounded,
      amount: 189.60,
      budget: 300,
      color: Color(0xFF62E8A0),
    ),
    Category(
      name: 'Entertain',
      icon: Icons.movie_rounded,
      amount: 126.40,
      budget: 200,
      color: Color(0xFFDA77FF),
    ),
  ];

  static final List<Transaction> transactions = [
    _tx('t1', 'Starbucks', 'Food', Icons.local_cafe_rounded, const Color(0xFFFF9A5C), 6.50, DateTime(2025, 6, 12)),
    _tx('t2', 'Uber', 'Transport', Icons.local_taxi_rounded, const Color(0xFF62E8A0), 18.40, DateTime(2025, 6, 12)),
    _tx('t3', 'Netflix', 'Entertain', Icons.play_circle_filled_rounded, const Color(0xFFDA77FF), 15.99, DateTime(2025, 6, 11)),
    _tx('t4', 'Zomato', 'Food', Icons.delivery_dining_rounded, const Color(0xFFFF9A5C), 42.80, DateTime(2025, 6, 11)),
    _tx('t5', 'IndiGo Airlines', 'Travel', Icons.flight_rounded, const Color(0xFF7B8FFF), 4280.00, DateTime(2025, 6, 10), subtitle: 'BLR → DEL'),
    _tx('t6', 'Apollo Pharmacy', 'Health', Icons.local_pharmacy_rounded, const Color(0xFF4ECDC4), 890.50, DateTime(2025, 6, 10)),
    _tx('t7', 'Amazon', 'Shopping', Icons.shopping_bag_rounded, const Color(0xFFFF6B9D), 1340.00, DateTime(2025, 6, 10), subtitle: 'Prime Order'),
    _tx('t8', 'BESCOM', 'Bills', Icons.bolt_rounded, const Color(0xFFFFBF47), 2100.00, DateTime(2025, 6, 9), subtitle: 'Electricity Bill'),
    _tx('t9', 'Swiggy', 'Food', Icons.fastfood_rounded, const Color(0xFFFF9A5C), 385.00, DateTime(2025, 6, 9)),
    _tx('t10', 'Myntra', 'Shopping', Icons.checkroom_rounded, const Color(0xFFFF6B9D), 2799.00, DateTime(2025, 6, 9), subtitle: '3 items'),
    _tx('t11', 'Rapido', 'Transport', Icons.electric_bike_rounded, const Color(0xFF62E8A0), 65.00, DateTime(2025, 6, 8)),
    _tx('t12', 'INOX', 'Entertain', Icons.theaters_rounded, const Color(0xFFDA77FF), 520.00, DateTime(2025, 6, 8), subtitle: '2 tickets'),
    _tx('t13', 'More Supermarket', 'Food', Icons.local_grocery_store_rounded, const Color(0xFFFF9A5C), 1850.00, DateTime(2025, 6, 8)),
    _tx('t14', 'Ola', 'Transport', Icons.directions_car_rounded, const Color(0xFF62E8A0), 220.00, DateTime(2025, 6, 7)),
    _tx('t15', 'Airtel', 'Bills', Icons.wifi_rounded, const Color(0xFFFFBF47), 599.00, DateTime(2025, 6, 7), subtitle: 'Monthly Plan'),
    _tx('t16', 'Cure.fit', 'Health', Icons.fitness_center_rounded, const Color(0xFF4ECDC4), 1499.00, DateTime(2025, 6, 7), subtitle: 'Gym Membership'),
    _tx('t17', 'Dominos', 'Food', Icons.local_pizza_rounded, const Color(0xFFFF9A5C), 455.00, DateTime(2025, 6, 6)),
    _tx('t18', 'MakeMyTrip', 'Travel', Icons.hotel_rounded, const Color(0xFF7B8FFF), 6200.00, DateTime(2025, 6, 6), subtitle: 'Hotel - 2 nights'),
    _tx('t19', 'Flipkart', 'Shopping', Icons.shopping_cart_rounded, const Color(0xFFFF6B9D), 3499.00, DateTime(2025, 6, 6), subtitle: 'Electronics'),
    _tx('t20', 'Spotify', 'Entertain', Icons.music_note_rounded, const Color(0xFFDA77FF), 119.00, DateTime(2025, 6, 5)),
    _tx('t21', 'BookMyShow', 'Entertain', Icons.confirmation_number_rounded, const Color(0xFFDA77FF), 780.00, DateTime(2025, 6, 5), subtitle: '2 tickets + snacks'),
    _tx('t22', 'BWSSB', 'Bills', Icons.water_drop_rounded, const Color(0xFFFFBF47), 380.00, DateTime(2025, 6, 5), subtitle: 'Water Bill'),
    _tx('t23', 'McDonalds', 'Food', Icons.lunch_dining_rounded, const Color(0xFFFF9A5C), 340.00, DateTime(2025, 6, 5)),
    _tx('t24', 'PharmEasy', 'Health', Icons.medication_rounded, const Color(0xFF4ECDC4), 2150.00, DateTime(2025, 6, 4), subtitle: 'Monthly meds'),
    _tx('t25', 'Decathlon', 'Shopping', Icons.sports_soccer_rounded, const Color(0xFFFF6B9D), 1800.00, DateTime(2025, 6, 4)),
    _tx('t26', 'BRTS Bus', 'Transport', Icons.directions_bus_rounded, const Color(0xFF62E8A0), 40.00, DateTime(2025, 6, 4)),
    _tx('t27', 'Namma Metro', 'Transport', Icons.train_rounded, const Color(0xFF62E8A0), 85.00, DateTime(2025, 6, 4)),
    _tx('t28', 'Haldirams', 'Food', Icons.bakery_dining_rounded, const Color(0xFFFF9A5C), 620.00, DateTime(2025, 6, 3)),
    _tx('t29', 'YouTube Premium', 'Entertain', Icons.smart_display_rounded, const Color(0xFFDA77FF), 189.00, DateTime(2025, 6, 3)),
    _tx('t30', 'Cleartrip', 'Travel', Icons.luggage_rounded, const Color(0xFF7B8FFF), 12400.00, DateTime(2025, 6, 3), subtitle: 'Round trip'),
    _tx('t31', 'Lenskart', 'Shopping', Icons.visibility_rounded, const Color(0xFFFF6B9D), 4500.00, DateTime(2025, 6, 3), subtitle: 'Blue light glasses'),
    _tx('t32', 'Nandos', 'Food', Icons.set_meal_rounded, const Color(0xFFFF9A5C), 780.00, DateTime(2025, 6, 2)),
    _tx('t33', 'Manipal Hospital', 'Health', Icons.local_hospital_rounded, const Color(0xFF4ECDC4), 3500.00, DateTime(2025, 6, 2), subtitle: 'Consultation'),
    _tx('t34', 'Juspay', 'Bills', Icons.account_balance_rounded, const Color(0xFFFFBF47), 5000.00, DateTime(2025, 6, 2), subtitle: 'Credit Card'),
    _tx('t35', 'Puma Store', 'Shopping', Icons.sports_rounded, const Color(0xFFFF6B9D), 2999.00, DateTime(2025, 6, 2)),
    _tx('t36', 'Uber Eats', 'Food', Icons.delivery_dining_rounded, const Color(0xFFFF9A5C), 290.00, DateTime(2025, 6, 1)),
    _tx('t37', 'redBus', 'Travel', Icons.directions_bus_filled_rounded, const Color(0xFF7B8FFF), 1800.00, DateTime(2025, 6, 1), subtitle: 'KSRTC Sleeper'),
    _tx('t38', 'Zepto', 'Food', Icons.local_convenience_store_rounded, const Color(0xFFFF9A5C), 875.00, DateTime(2025, 5, 31)),
    _tx('t39', 'Steam', 'Entertain', Icons.videogame_asset_rounded, const Color(0xFFDA77FF), 499.00, DateTime(2025, 5, 31), subtitle: 'Game Purchase'),
    _tx('t40', 'Jio Fiber', 'Bills', Icons.router_rounded, const Color(0xFFFFBF47), 1199.00, DateTime(2025, 5, 31), subtitle: 'Internet Plan'),
    _tx('t41', 'Ikea', 'Shopping', Icons.chair_rounded, const Color(0xFFFF6B9D), 6700.00, DateTime(2025, 5, 30), subtitle: '3 items'),
    _tx('t42', 'Aster Pharmacy', 'Health', Icons.medical_services_rounded, const Color(0xFF4ECDC4), 450.00, DateTime(2025, 5, 30)),
    _tx('t43', 'KFC', 'Food', Icons.set_meal_rounded, const Color(0xFFFF9A5C), 410.00, DateTime(2025, 5, 30)),
    _tx('t44', 'OYO Rooms', 'Travel', Icons.hotel_rounded, const Color(0xFF7B8FFF), 3200.00, DateTime(2025, 5, 29), subtitle: 'Weekend stay'),
    _tx('t45', 'Bluestar AC', 'Bills', Icons.ac_unit_rounded, const Color(0xFFFFBF47), 12000.00, DateTime(2025, 5, 29), subtitle: 'Service + Gas'),
    _tx('t46', 'Nykaa', 'Shopping', Icons.face_rounded, const Color(0xFFFF6B9D), 1890.00, DateTime(2025, 5, 28)),
    _tx('t47', 'Metro Supermarket', 'Food', Icons.local_grocery_store_rounded, const Color(0xFFFF9A5C), 3200.00, DateTime(2025, 5, 28)),
    _tx('t48', 'Yulu Bike', 'Transport', Icons.pedal_bike_rounded, const Color(0xFF62E8A0), 120.00, DateTime(2025, 5, 28)),
    _tx('t49', 'Hotstar', 'Entertain', Icons.live_tv_rounded, const Color(0xFFDA77FF), 299.00, DateTime(2025, 5, 27), subtitle: 'Annual Plan (1/12)'),
    _tx('t50', 'Cloudnine', 'Health', Icons.pregnant_woman_rounded, const Color(0xFF4ECDC4), 2800.00, DateTime(2025, 5, 27), subtitle: 'Lab Tests'),
    _tx('t51', 'Tanishq', 'Shopping', Icons.diamond_rounded, const Color(0xFFFF6B9D), 15000.00, DateTime(2025, 5, 26), subtitle: 'Silver Pendant'),
    _tx('t52', 'Chai Point', 'Food', Icons.emoji_food_beverage_rounded, const Color(0xFFFF9A5C), 95.00, DateTime(2025, 5, 26)),
    _tx('t53', 'GoAir', 'Travel', Icons.flight_takeoff_rounded, const Color(0xFF7B8FFF), 8500.00, DateTime(2025, 5, 25), subtitle: 'BLR → GOI'),
    _tx('t54', 'BBMP', 'Bills', Icons.home_work_rounded, const Color(0xFFFFBF47), 4200.00, DateTime(2025, 5, 25), subtitle: 'Property Tax'),
    _tx('t55', 'Paytm', 'Bills', Icons.account_balance_wallet_rounded, const Color(0xFFFFBF47), 2000.00, DateTime(2025, 5, 24), subtitle: 'Wallet Top-up'),
    _tx('t56', 'Rapido Auto', 'Transport', Icons.electric_rickshaw_rounded, const Color(0xFF62E8A0), 95.00, DateTime(2025, 5, 24)),
    _tx('t57', 'Salary Credit', 'Income', Icons.account_balance_rounded, const Color(0xFF00E5CC), 85000.00, DateTime(2025, 5, 24), isCredit: true, subtitle: 'June 2025 Salary'),
  ];

  static Transaction _tx(
      String id,
      String merchant,
      String category,
      IconData icon,
      Color color,
      double amount,
      DateTime date, {
        bool isCredit = false,
        String? subtitle,
      }) {
    return Transaction(
      id: id,
      merchant: merchant,
      category: category,
      icon: icon,
      iconColor: color,
      amount: amount,
      date: date,
      isCredit: isCredit,
      subtitle: subtitle,
    );
  }
}