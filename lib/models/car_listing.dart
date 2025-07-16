class CarListing {
  final int id;
  final String? title;
  final String? description;
  final int userId;
  final double? price;
  final String? currency;
  final int? mileageKm;
  final DateTime? firstRegistrationDate;
  final DateTime? registrationExpiryDate;
  final int? fuelTypeId;
  final int? transmissionTypeId;
  final int? bodyTypeId;
  final int? powerHp;
  final double? engineSize;
  final String? color;
  final int? doors;
  final int? seats;
  final int? conditionId;
  final String? vin;
  final int? manufactureYear;
  final int? brandId;
  final int? modelId;
  final int? addressId;
  final int? dealerId;
  final int? carStatusId;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? primaryImageUrl;

  CarListing({
    required this.id,
    this.title,
    this.description,
    required this.userId,
    this.price,
    this.currency,
    this.mileageKm,
    this.firstRegistrationDate,
    this.registrationExpiryDate,
    this.fuelTypeId,
    this.transmissionTypeId,
    this.bodyTypeId,
    this.powerHp,
    this.engineSize,
    this.color,
    this.doors,
    this.seats,
    this.conditionId,
    this.vin,
    this.manufactureYear,
    this.brandId,
    this.modelId,
    this.addressId,
    this.dealerId,
    this.carStatusId,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.primaryImageUrl,
  });

  factory CarListing.fromJson(Map<String, dynamic> json) => CarListing(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    userId: json['userId'],
    price: (json['price'] as num?)?.toDouble(),
    currency: json['currency'],
    mileageKm: json['mileageKm'],
    firstRegistrationDate: json['firstRegistrationDate'] != null
        ? DateTime.parse(json['firstRegistrationDate'])
        : null,
    registrationExpiryDate: json['registrationExpiryDate'] != null
        ? DateTime.parse(json['registrationExpiryDate'])
        : null,
    fuelTypeId: json['fuelTypeId'],
    transmissionTypeId: json['transmissionTypeId'],
    bodyTypeId: json['bodyTypeId'],
    powerHp: json['powerHp'],
    engineSize: (json['engineSize'] as num?)?.toDouble(),
    color: json['color'],
    doors: json['doors'],
    seats: json['seats'],
    conditionId: json['conditionId'],
    vin: json['vin'],
    manufactureYear: json['manufactureYear'],
    brandId: json['brandId'],
    modelId: json['modelId'],
    addressId: json['addressId'],
    dealerId: json['dealerId'],
    carStatusId: json['carStatusId'],
    isActive: json['isActive'],
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : null,
    updatedAt: json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : null,
    primaryImageUrl: json['primaryImageUrl'],
  );
}
