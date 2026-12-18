import 'package:flutter/material.dart';

class IconCatalog {
  IconCatalog._();

  static const Map<String, IconData> icons = {
    // Accounts
    'wallet': Icons.account_balance_wallet_rounded,
    'payments': Icons.payments_rounded,
    'smartphone': Icons.smartphone_rounded,
    'bank': Icons.account_balance_rounded,
    'credit_card': Icons.credit_card_rounded,
    'savings': Icons.savings_rounded,

    // Expense categories
    'restaurant': Icons.restaurant_rounded,
    'directions_bus': Icons.directions_bus_rounded,
    'shopping_bag': Icons.shopping_bag_rounded,
    'receipt_long': Icons.receipt_long_rounded,
    'home': Icons.home_rounded,
    'school': Icons.school_rounded,
    'medical_services': Icons.medical_services_rounded,
    'movie': Icons.movie_rounded,
    'wifi': Icons.wifi_rounded,
    'subscriptions': Icons.subscriptions_rounded,
    'person': Icons.person_rounded,
    'category': Icons.category_rounded,
    'local_cafe': Icons.local_cafe_rounded,
    'shopping_cart': Icons.shopping_cart_rounded,
    'bolt': Icons.bolt_rounded,
    'fitness_center': Icons.fitness_center_rounded,
    'pets': Icons.pets_rounded,
    'card_giftcard': Icons.card_giftcard_rounded,
    'flight': Icons.flight_rounded,
    'tune': Icons.tune_rounded,

    // Income categories
    'work': Icons.work_rounded,
    'laptop': Icons.laptop_mac_rounded,
    'volunteer_activism': Icons.volunteer_activism_rounded,
    'redeem': Icons.redeem_rounded,
    'trending_up': Icons.trending_up_rounded,
    'attach_money': Icons.attach_money_rounded,

    // Transport methods
    'pedal_bike': Icons.pedal_bike_rounded,
    'electric_rickshaw': Icons.electric_rickshaw_rounded,
    'local_taxi': Icons.local_taxi_rounded,
    'two_wheeler': Icons.two_wheeler_rounded,
    'train': Icons.train_rounded,
    'directions_boat': Icons.directions_boat_rounded,
    'directions_walk': Icons.directions_walk_rounded,
    'directions_car': Icons.directions_car_rounded,

    // Subscriptions
    'live_tv': Icons.live_tv_rounded,
    'music_note': Icons.music_note_rounded,
    'cloud': Icons.cloud_rounded,
    'sports_esports': Icons.sports_esports_rounded,
    'newspaper': Icons.newspaper_rounded,
    'auto_awesome': Icons.auto_awesome_rounded,
  };

  static IconData fromKey(String key) =>
      icons[key] ?? Icons.category_rounded;

  static const List<int> palette = [
    0xFF0D9488, // Teal
    0xFF2563EB, // Blue
    0xFFE11D48, // Rose
    0xFFD97706, // Amber
    0xFF7C3AED, // Violet
    0xFF059669, // Emerald
    0xFFEA580C, // Orange
    0xFF0284C7, // Sky
    0xFFDB2777, // Pink
    0xFF4F46E5, // Indigo
    0xFF65A30D, // Lime
    0xFF475569, // Slate
  ];
}
