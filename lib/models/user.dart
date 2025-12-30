class User {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? avatarUrl;
  final DateTime createdAt;
  final bool isOwner;
  final double? rating;
  final int? reviewCount;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.avatarUrl,
    required this.createdAt,
    this.isOwner = false,
    this.rating,
    this.reviewCount,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'avatarUrl': avatarUrl,
      'createdAt': createdAt.toIso8601String(),
      'isOwner': isOwner,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      avatarUrl: json['avatarUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      isOwner: json['isOwner'] ?? false,
      rating: json['rating']?.toDouble(),
      reviewCount: json['reviewCount'],
    );
  }
}

