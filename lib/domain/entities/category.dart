import 'package:flutter/material.dart';
import 'package:artaku/domain/entities/transaction.dart';

/// Category Entity
class Category {
  final String id;
  final String name;
  final String iconName;
  final String colorHex;
  final TransactionType type;
  final bool isDefault;

  Category({
    required this.id,
    required this.name,
    required this.iconName,
    required this.colorHex,
    required this.type,
    this.isDefault = false,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      iconName: json['icon_name'] as String,
      colorHex: json['color_hex'] as String,
      type: TransactionType.values.firstWhere((e) => e.name == json['type']),
      isDefault: (json['is_default'] as int) == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon_name': iconName,
      'color_hex': colorHex,
      'type': type.name,
      'is_default': isDefault ? 1 : 0,
    };
  }

  Category copyWith({
    String? id,
    String? name,
    String? iconName,
    String? colorHex,
    TransactionType? type,
    bool? isDefault,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      type: type ?? this.type,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Color get color => Color(int.parse(colorHex.replaceFirst('#', '0xFF')));

  /// Get Color object from hex string
  Color getColor() => color;

  /// Get IconData from icon name string
  IconData getIconData() {
    // Map icon names to IconData
    const iconMap = {
      // Expense icons
      'restaurant': Icons.restaurant,
      'directions_car': Icons.directions_car,
      'shopping_bag': Icons.shopping_bag,
      'movie': Icons.movie,
      'receipt_long': Icons.receipt_long,
      'local_hospital': Icons.local_hospital,
      'school': Icons.school,
      'more_horiz': Icons.more_horiz,

      // Income icons
      'work': Icons.work,
      'star': Icons.star,
      'laptop_mac': Icons.laptop_mac,
      'business': Icons.business,
      'trending_up': Icons.trending_up,
      'account_balance': Icons.account_balance,
      'savings': Icons.savings,
      'percent': Icons.percent,
      'home': Icons.home,
      'replay': Icons.replay,
      'card_giftcard': Icons.card_giftcard,
      'attach_money': Icons.attach_money,
    };

    return iconMap[iconName] ?? Icons.category;
  }
}
