class SalesData {
  final String id;
  final String productId;
  final String productName;
  final String customerName;
  final String customerType; // 'individual' or 'company'
  final int quantity;
  final double pricePerUnit;
  final double totalPrice;
  final DateTime saleDate;
  final String status; // 'completed', 'pending', 'cancelled'
  final String? notes;
  final String? paymentMethod;
  final String? deliveryAddress;
  final double sales;
  final double purchase;

  SalesData({
    required this.id,
    required this.productId,
    required this.productName,
    required this.customerName,
    required this.customerType,
    required this.quantity,
    required this.pricePerUnit,
    required this.totalPrice,
    required this.saleDate,
    required this.status,
    this.notes,
    this.paymentMethod,
    this.deliveryAddress,
    required this.sales,
    required this.purchase,
  });

  factory SalesData.fromJson(Map<String, dynamic> json) {
    return SalesData(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      customerName: json['customerName'] ?? '',
      customerType: json['customerType'] ?? 'individual',
      quantity: json['quantity'] ?? 0,
      pricePerUnit: (json['pricePerUnit'] ?? 0.0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0.0).toDouble(),
      saleDate: json['saleDate'] != null
          ? DateTime.parse(json['saleDate'])
          : DateTime.now(),
      status: json['status'] ?? 'completed',
      notes: json['notes'],
      paymentMethod: json['paymentMethod'],
      deliveryAddress: json['deliveryAddress'],
      sales: json['sales'] ?? 0.0,
      purchase: json['purchase'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'customerName': customerName,
      'customerType': customerType,
      'quantity': quantity,
      'pricePerUnit': pricePerUnit,
      'totalPrice': totalPrice,
      'saleDate': saleDate.toIso8601String(),
      'status': status,
      'notes': notes,
      'paymentMethod': paymentMethod,
      'deliveryAddress': deliveryAddress,
      'sales': sales,
      'purchase': purchase,
    };
  }

  SalesData copyWith({
    String? id,
    String? productId,
    String? productName,
    String? customerName,
    String? customerType,
    int? quantity,
    double? pricePerUnit,
    double? totalPrice,
    DateTime? saleDate,
    String? status,
    String? notes,
    String? paymentMethod,
    String? deliveryAddress,
    double? sales,
    double? purchase,
  }) {
    return SalesData(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      customerName: customerName ?? this.customerName,
      customerType: customerType ?? this.customerType,
      quantity: quantity ?? this.quantity,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
      totalPrice: totalPrice ?? this.totalPrice,
      saleDate: saleDate ?? this.saleDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      sales: sales ?? this.sales,
      purchase: purchase ?? this.purchase,
    );
  }
} 