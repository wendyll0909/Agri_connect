class ListingModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String currency;
  final String unit;
  final int quantity;
  final String category;
  final List<String> images;
  final String sellerId;
  final String sellerName;
  final String location;
  final double latitude;
  final double longitude;
  final DateTime harvestDate;
  final DateTime postedDate;
  final bool isOrganic;
  final bool isNegotiable;
  final String status; // available, sold, reserved
  final int views;
  final int saves;

  ListingModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.currency = '₱',
    required this.unit,
    required this.quantity,
    required this.category,
    this.images = const [],
    required this.sellerId,
    required this.sellerName,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.harvestDate,
    required this.postedDate,
    this.isOrganic = false,
    this.isNegotiable = true,
    this.status = 'available',
    this.views = 0,
    this.saves = 0,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      currency: json['currency'] ?? '₱',
      unit: json['unit'] ?? '',
      quantity: json['quantity'] ?? 0,
      category: json['category'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      sellerId: json['sellerId'] ?? '',
      sellerName: json['sellerName'] ?? '',
      location: json['location'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      harvestDate: DateTime.parse(json['harvestDate'] ?? DateTime.now().toIso8601String()),
      postedDate: DateTime.parse(json['postedDate'] ?? DateTime.now().toIso8601String()),
      isOrganic: json['isOrganic'] ?? false,
      isNegotiable: json['isNegotiable'] ?? true,
      status: json['status'] ?? 'available',
      views: json['views'] ?? 0,
      saves: json['saves'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'currency': currency,
      'unit': unit,
      'quantity': quantity,
      'category': category,
      'images': images,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'harvestDate': harvestDate.toIso8601String(),
      'postedDate': postedDate.toIso8601String(),
      'isOrganic': isOrganic,
      'isNegotiable': isNegotiable,
      'status': status,
      'views': views,
      'saves': saves,
    };
  }

  String get formattedPrice => '$currency${price.toStringAsFixed(2)}/$unit';
  String get quantityInfo => '$quantity $unit${quantity > 1 ? 's' : ''} available';
  
  bool get isAvailable => status == 'available';
  bool get isSold => status == 'sold';
  bool get isReserved => status == 'reserved';
}