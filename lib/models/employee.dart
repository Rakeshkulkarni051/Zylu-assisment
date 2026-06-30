class Employee {
  final String id;
  final String name;
  final String designation;
  final String joiningDate; // format: yyyy-MM-dd
  final bool isActive;
  final String department;
  final String email;
  final String phone;
  final String avatarColor;

  Employee({
    required this.id,
    required this.name,
    required this.designation,
    required this.joiningDate,
    required this.isActive,
    required this.department,
    required this.email,
    required this.phone,
    required this.avatarColor,
  });

  factory Employee.fromMap(String id, Map<String, dynamic> map) {
    return Employee(
      id: id,
      name: map['name'] ?? '',
      designation: map['designation'] ?? '',
      joiningDate: map['joiningDate'] ?? '',
      isActive: map['isActive'] ?? false,
      department: map['department'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      avatarColor: map['avatarColor'] ?? '#6C63FF',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'designation': designation,
      'joiningDate': joiningDate,
      'isActive': isActive,
      'department': department,
      'email': email,
      'phone': phone,
      'avatarColor': avatarColor,
    };
  }
}
