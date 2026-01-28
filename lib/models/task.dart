class Task {
  final String id;
  final String stockId;
  final String clothType;
  final String color;
  final String material;
  final double metersUsed;
  final double weightUsed;
  final int targetProducts;
  final String purpose;
  final List<String> assignedEmployees;
  final DateTime startDate;
  final DateTime? endDate;
  final String status; // 'ongoing', 'completed', 'cancelled'
  final int completedPercentage;
  final String? notes;

  Task({
    required this.id,
    required this.stockId,
    required this.clothType,
    required this.color,
    required this.material,
    required this.metersUsed,
    required this.weightUsed,
    required this.targetProducts,
    required this.purpose,
    required this.assignedEmployees,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.completedPercentage,
    this.notes,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      stockId: json['stockId'],
      clothType: json['clothType'],
      color: json['color'],
      material: json['material'],
      metersUsed: json['metersUsed'].toDouble(),
      weightUsed: json['weightUsed'].toDouble(),
      targetProducts: json['targetProducts'],
      purpose: json['purpose'],
      assignedEmployees: List<String>.from(json['assignedEmployees']),
      startDate: DateTime.parse(json['startDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      status: json['status'],
      completedPercentage: json['completedPercentage'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'stockId': stockId,
      'clothType': clothType,
      'color': color,
      'material': material,
      'metersUsed': metersUsed,
      'weightUsed': weightUsed,
      'targetProducts': targetProducts,
      'purpose': purpose,
      'assignedEmployees': assignedEmployees,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status,
      'completedPercentage': completedPercentage,
      'notes': notes,
    };
  }

  Task copyWith({
    String? id,
    String? stockId,
    String? clothType,
    String? color,
    String? material,
    double? metersUsed,
    double? weightUsed,
    int? targetProducts,
    String? purpose,
    List<String>? assignedEmployees,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? completedPercentage,
    String? notes,
  }) {
    return Task(
      id: id ?? this.id,
      stockId: stockId ?? this.stockId,
      clothType: clothType ?? this.clothType,
      color: color ?? this.color,
      material: material ?? this.material,
      metersUsed: metersUsed ?? this.metersUsed,
      weightUsed: weightUsed ?? this.weightUsed,
      targetProducts: targetProducts ?? this.targetProducts,
      purpose: purpose ?? this.purpose,
      assignedEmployees: assignedEmployees ?? this.assignedEmployees,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      completedPercentage: completedPercentage ?? this.completedPercentage,
      notes: notes ?? this.notes,
    );
  }
} 