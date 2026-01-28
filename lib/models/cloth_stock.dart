class ClothStock {
  final String id;
  final String type;
  final String color;
  final double quantity; // in meters
  final double value;
  final String supplier;
  final String qualityGrade;
  final String storageLocation;
  final DateTime purchaseDate;
  final String status;
  final String materialType;
  final String materialGrade;
  final double weight; // in kg
  final List<String>? mediaUrls; // URLs to stored media files

  ClothStock({
    required this.id,
    required this.type,
    required this.color,
    required this.quantity,
    required this.value,
    required this.supplier,
    required this.qualityGrade,
    required this.storageLocation,
    required this.purchaseDate,
    required this.status,
    required this.materialType,
    required this.materialGrade,
    required this.weight,
    this.mediaUrls,
  });

  factory ClothStock.fromJson(Map<String, dynamic> json) {
    return ClothStock(
      id: json['id'],
      type: json['type'],
      color: json['color'],
      quantity: json['quantity'].toDouble(),
      value: json['value'].toDouble(),
      supplier: json['supplier'],
      qualityGrade: json['qualityGrade'],
      storageLocation: json['storageLocation'],
      purchaseDate: DateTime.parse(json['purchaseDate']),
      status: json['status'],
      materialType: json['materialType'] ?? '',
      materialGrade: json['materialGrade'] ?? 'Standard',
      weight: json['weight']?.toDouble() ?? 0.0,
      mediaUrls: json['mediaUrls'] != null 
          ? List<String>.from(json['mediaUrls'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'color': color,
      'quantity': quantity,
      'value': value,
      'supplier': supplier,
      'qualityGrade': qualityGrade,
      'storageLocation': storageLocation,
      'purchaseDate': purchaseDate.toIso8601String(),
      'status': status,
      'materialType': materialType,
      'materialGrade': materialGrade,
      'weight': weight,
      'mediaUrls': mediaUrls,
    };
  }
} 