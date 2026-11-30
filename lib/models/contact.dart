import 'package:uuid/uuid.dart';
import 'dart:convert';

class Contact {
  final String id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final String? company;
  final String? jobTitle;
  final String? address;
  final String? website;
  final String? notes;
  final List<String> tagIds;
  final String? categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;
  final String? profileImagePath;
  final Map<String, String> socialLinks;
  final String? emoji;

  Contact({
    String? id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.phone,
    this.company,
    this.jobTitle,
    this.address,
    this.website,
    this.notes,
    List<String>? tagIds,
    this.categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isFavorite = false,
    this.profileImagePath,
    Map<String, String>? socialLinks,
    this.emoji,
  })  : id = id ?? const Uuid().v4(),
        tagIds = tagIds ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now(),
        socialLinks = socialLinks ?? const {};

  String get fullName => '$firstName $lastName'.trim();
  String get initials =>
      '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'
          .toUpperCase();

  Contact copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? company,
    String? jobTitle,
    String? address,
    String? website,
    String? notes,
    List<String>? tagIds,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
    String? profileImagePath,
    Map<String, String>? socialLinks,
    String? emoji,
  }) {
    return Contact(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      company: company ?? this.company,
      jobTitle: jobTitle ?? this.jobTitle,
      address: address ?? this.address,
      website: website ?? this.website,
      notes: notes ?? this.notes,
      tagIds: tagIds ?? this.tagIds,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      isFavorite: isFavorite ?? this.isFavorite,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      socialLinks: socialLinks ?? this.socialLinks,
      emoji: emoji ?? this.emoji,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'company': company,
      'jobTitle': jobTitle,
      'address': address,
      'website': website,
      'notes': notes,
      'tagIds': tagIds.join(','),
      'categoryId': categoryId,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'isFavorite': isFavorite ? 1 : 0,
      'profileImagePath': profileImagePath,
      'socialLinks': jsonEncode(socialLinks),
      'emoji': emoji,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    Map<String, String> parsedSocial = const {};
    final dynamic sl = map['socialLinks'];
    if (sl != null && sl is String && sl.isNotEmpty) {
      try {
        final decoded = jsonDecode(sl);
        if (decoded is Map) {
          parsedSocial = decoded.map((key, value) => MapEntry(
                key.toString(),
                value?.toString() ?? '',
              ));
        }
      } catch (_) {}
    }
    return Contact(
      id: map['id'],
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'],
      phone: map['phone'],
      company: map['company'],
      jobTitle: map['jobTitle'],
      address: map['address'],
      website: map['website'],
      notes: map['notes'],
      tagIds: map['tagIds'] != null && map['tagIds'].isNotEmpty
          ? map['tagIds'].split(',')
          : [],
      categoryId: map['categoryId'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt']),
      isFavorite: map['isFavorite'] == 1,
      profileImagePath: map['profileImagePath'],
      socialLinks: parsedSocial,
      emoji: map['emoji'],
    );
  }

  @override
  String toString() {
    return 'Contact{id: $id, fullName: $fullName, email: $email, phone: $phone}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Contact && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
