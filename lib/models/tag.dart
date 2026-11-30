import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class Tag {
  final String id;
  final String name;
  final String description;
  final Color color;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int contactCount;

  Tag({
    String? id,
    required this.name,
    this.description = '',
    required this.color,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.contactCount = 0,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Tag copyWith({
    String? id,
    String? name,
    String? description,
    Color? color,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? contactCount,
  }) {
    return Tag(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      contactCount: contactCount ?? this.contactCount,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color.toARGB32(),
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory Tag.fromMap(Map<String, dynamic> map) {
    return Tag(
      id: map['id'],
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      color: Color(map['color'] ?? Colors.blue.toARGB32()),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt']),
      contactCount: map['contactCount'] ?? 0,
    );
  }

  @override
  String toString() {
    return 'Tag{id: $id, name: $name, contactCount: $contactCount}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Tag && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Predefined tag colors
class TagColors {
  static const List<Color> predefined = [
    Color(0xFFEF4444), // Red
    Color(0xFFF97316), // Orange
    Color(0xFFD97706), // Amber 600 (Darker)
    Color(0xFF84CC16), // Lime
    Color(0xFF22C55E), // Green
    Color(0xFF14B8A6), // Teal
    Color(0xFF06B6D4), // Cyan
    Color(0xFF3B82F6), // Blue
    Color(0xFF6366F1), // Indigo
    Color(0xFF8B5CF6), // Violet
    Color(0xFFD946EF), // Fuchsia
    Color(0xFFEC4899), // Pink
  ];

  static final Random _rand = Random();

  static Color getRandomColor() {
    return predefined[_rand.nextInt(predefined.length)];
  }
}
