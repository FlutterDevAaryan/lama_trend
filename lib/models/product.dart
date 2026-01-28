class Product {
  final String id;
  final String name;
  final String clothType;
  final String color;
  final String material;
  final int quantity;
  final double weight;
  final String purpose; // e.g., "Pyjamas", "Shorts", "Shirts"
  final DateTime productionDate;
  final String status; // 'available', 'sold', 'reserved'
  final String? notes;
  final List<String>? mediaUrls; // URLs to stored media files

  Product({
    required this.id,
    required this.name,
    required this.clothType,
    required this.color,
    required this.material,
    required this.quantity,
    required this.weight,
    required this.purpose,
    required this.productionDate,
    required this.status,
    this.notes,
    this.mediaUrls,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      clothType: json['clothType'] ?? '',
      color: json['color'] ?? '',
      material: json['material'] ?? '',
      quantity: json['quantity'] ?? 0,
      weight: (json['weight'] ?? 0.0).toDouble(),
      purpose: json['purpose'] ?? '',
      productionDate: json['productionDate'] != null
          ? DateTime.parse(json['productionDate'])
          : DateTime.now(),
      status: json['status'] ?? 'available',
      notes: json['notes'],
      mediaUrls: json['mediaUrls'] != null
          ? List<String>.from(json['mediaUrls'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'clothType': clothType,
      'color': color,
      'material': material,
      'quantity': quantity,
      'weight': weight,
      'purpose': purpose,
      'productionDate': productionDate.toIso8601String(),
      'status': status,
      'notes': notes,
      'mediaUrls': mediaUrls,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? clothType,
    String? color,
    String? material,
    int? quantity,
    double? weight,
    String? purpose,
    DateTime? productionDate,
    String? status,
    String? notes,
    List<String>? mediaUrls,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      clothType: clothType ?? this.clothType,
      color: color ?? this.color,
      material: material ?? this.material,
      quantity: quantity ?? this.quantity,
      weight: weight ?? this.weight,
      purpose: purpose ?? this.purpose,
      productionDate: productionDate ?? this.productionDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      mediaUrls: mediaUrls ?? this.mediaUrls,
    );
  }
} 