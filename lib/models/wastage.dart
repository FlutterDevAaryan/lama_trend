class Wastage {
  final String id;
  final String clothType;
  final String clothColor;
  final double quantity; // in meters
  final String reason;
  final double estimatedLoss;
  final double recoveryValue;
  final String workerName;
  final DateTime date;
  final String status;

  Wastage({
    required this.id,
    required this.clothType,
    required this.clothColor,
    required this.quantity,
    required this.reason,
    required this.estimatedLoss,
    required this.recoveryValue,
    required this.workerName,
    required this.date,
    required this.status,
  });

  factory Wastage.fromJson(Map<String, dynamic> json) {
    return Wastage(
      id: json['id'],
      clothType: json['clothType'],
      clothColor: json['clothColor'],
      quantity: json['quantity'].toDouble(),
      reason: json['reason'],
      estimatedLoss: json['estimatedLoss'].toDouble(),
      recoveryValue: json['recoveryValue'].toDouble(),
      workerName: json['workerName'],
      date: DateTime.parse(json['date']),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clothType': clothType,
      'clothColor': clothColor,
      'quantity': quantity,
      'reason': reason,
      'estimatedLoss': estimatedLoss,
      'recoveryValue': recoveryValue,
      'workerName': workerName,
      'date': date.toIso8601String(),
      'status': status,
    };
  }
} 