import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int contactCount;
  final bool isDefault;

  Category({
    String? id,
    required this.name,
    this.description = '',
    required this.icon,
    required this.color,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.contactCount = 0,
    this.isDefault = false,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Category copyWith({
    String? id,
    String? name,
    String? description,
    IconData? icon,
    Color? color,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? contactCount,
    bool? isDefault,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      contactCount: contactCount ?? this.contactCount,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconCodePoint': icon.codePoint,
      'iconFontFamily': icon.fontFamily,
      'color': color.toARGB32(),
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'isDefault': isDefault ? 1 : 0,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'],
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      icon: IconData(
        map['iconCodePoint'] ?? Icons.folder.codePoint,
        fontFamily: map['iconFontFamily'] ?? Icons.folder.fontFamily,
      ),
      color: Color(map['color'] ?? Colors.blue.toARGB32()),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt']),
      contactCount: map['contactCount'] ?? 0,
      isDefault: map['isDefault'] == 1,
    );
  }

  @override
  String toString() {
    return 'Category{id: $id, name: $name, contactCount: $contactCount}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Default categories
class DefaultCategories {
  static List<Category> get all => [
        Category(
          id: 'personal',
          name: 'Personal',
          description: 'Personal contacts',
          icon: Icons.person,
          color: const Color(0xFF4ECDC4),
          isDefault: true,
        ),
        Category(
          id: 'work',
          name: 'Work',
          description: 'Work-related contacts',
          icon: Icons.work,
          color: const Color(0xFFC8F366),
          isDefault: true,
        ),
        Category(
          id: 'family',
          name: 'Family',
          description: 'Family members',
          icon: Icons.family_restroom,
          color: const Color(0xFFFF6B6B),
          isDefault: true,
        ),
        Category(
          id: 'friends',
          name: 'Friends',
          description: 'Friends and social contacts',
          icon: Icons.group,
          color: const Color(0xFF96CEB4),
          isDefault: true,
        ),
        Category(
          id: 'business',
          name: 'Business',
          description: 'Business contacts',
          icon: Icons.business,
          color: const Color(0xFFFECA57),
          isDefault: true,
        ),
      ];
}
