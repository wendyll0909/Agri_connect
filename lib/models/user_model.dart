class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String userType;
  final String location;
  final String? profileImage;
  final DateTime joinedDate;
  final bool isVerified;
  final double rating;
  final int totalTransactions;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.userType,
    required this.location,
    this.profileImage,
    required this.joinedDate,
    this.isVerified = false,
    this.rating = 0.0,
    this.totalTransactions = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      userType: json['userType'] ?? 'farmer',
      location: json['location'] ?? '',
      profileImage: json['profileImage'],
      joinedDate: DateTime.parse(json['joinedDate'] ?? DateTime.now().toIso8601String()),
      isVerified: json['isVerified'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalTransactions: json['totalTransactions'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'userType': userType,
      'location': location,
      'profileImage': profileImage,
      'joinedDate': joinedDate.toIso8601String(),
      'isVerified': isVerified,
      'rating': rating,
      'totalTransactions': totalTransactions,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? userType,
    String? location,
    String? profileImage,
    DateTime? joinedDate,
    bool? isVerified,
    double? rating,
    int? totalTransactions,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      userType: userType ?? this.userType,
      location: location ?? this.location,
      profileImage: profileImage ?? this.profileImage,
      joinedDate: joinedDate ?? this.joinedDate,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalTransactions: totalTransactions ?? this.totalTransactions,
    );
  }
}