class Staff {
  final String id;
  final String name;
  final String role;
  String currentTask;
  bool isPresent;
  final String phone;
  final String shift;
  DateTime? hireDate;

  Staff({
    required this.id,
    required this.name,
    required this.role,
    this.currentTask = 'لا يوجد',
    this.isPresent = true,
    this.phone = '',
    this.shift = 'صباحي',
    this.hireDate,
  });
  
  // دالة النسخ
  Staff copy({
    String? id,
    String? name,
    String? role,
    String? currentTask,
    bool? isPresent,
    String? phone,
    String? shift,
    DateTime? hireDate,
  }) {
    return Staff(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      currentTask: currentTask ?? this.currentTask,
      isPresent: isPresent ?? this.isPresent,
      phone: phone ?? this.phone,
      shift: shift ?? this.shift,
      hireDate: hireDate ?? this.hireDate,
    );
  }
}

// البيانات التجريبية
List<Staff> globalStaff = [
  Staff(
    id: '1',
    name: 'أحمد منصور',
    role: 'مشرف ألعاب',
    currentTask: 'فحص القطار السريع',
    phone: '0501234567',
    shift: 'صباحي',
    hireDate: DateTime(2024, 1, 15),
  ),
  Staff(
    id: '2',
    name: 'سارة حسن',
    role: 'خدمة عملاء',
    currentTask: 'استقبال الزوار',
    shift: 'مسائي',
    phone: '0501234568',
    hireDate: DateTime(2024, 2, 1),
  ),
  Staff(
    id: '3',
    name: 'محمد علي',
    role: 'صيانة',
    isPresent: false,
    currentTask: 'صيانة العجلة',
    phone: '0501234569',
    shift: 'صباحي',
    hireDate: DateTime(2024, 1, 20),
  ),
];