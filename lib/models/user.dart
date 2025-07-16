class User {
  final int id;
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? userImage;
  final bool? isVerified;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({
    required this.id,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.userImage,
    this.isVerified,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    fullName: json['fullName'],
    email: json['email'],
    phoneNumber: json['phoneNumber'],
    userImage: json['userImage'],
    isVerified: json['isVerified'],
    isActive: json['isActive'],
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : null,
    updatedAt: json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : null,
  );
}
