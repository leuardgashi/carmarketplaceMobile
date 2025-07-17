class CarImage {
  final int id;
  final int carId;
  final String? imageUrl;
  final bool? isPrimary;

  CarImage({
    required this.id,
    required this.carId,
    this.imageUrl,
    this.isPrimary,
  });

  factory CarImage.fromJson(Map<String, dynamic> json) => CarImage(
    id: json['id'],
    carId: json['carId'],
    imageUrl: json['imageUrl'],
    isPrimary: json['isPrimary'],
  );
}
