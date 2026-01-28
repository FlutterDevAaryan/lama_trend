class Staff {
  final String id;
  final String name;
  final String role;
  final String phone;
  final String address;
  final double salary;
  final int performance;
  final String status;
  final String skills;
  final String photoUrl;
  final DateTime joinDate;

  Staff({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.address,
    required this.salary,
    required this.performance,
    required this.status,
    required this.skills,
    this.photoUrl = '',
    required this.joinDate,
  });

  factory Staff.fromJson(Map<String, dynamic> json) {
    return Staff(
      id: json['id'],
      name: json['name'],
      role: json['role'],
      phone: json['phone'],
      address: json['address'],
      salary: json['salary'].toDouble(),
      performance: json['performance'],
      status: json['status'],
      skills: json['skills'],
      photoUrl: json['photoUrl'] ?? '',
      joinDate: DateTime.parse(json['joinDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'phone': phone,
      'address': address,
      'salary': salary,
      'performance': performance,
      'status': status,
      'skills': skills,
      'photoUrl': photoUrl,
      'joinDate': joinDate.toIso8601String(),
    };
  }
} 