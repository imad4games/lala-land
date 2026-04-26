class User {
  final String id;
  final String name;
  final String phone;
  String password;
  DateTime? createdAt;

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.password,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'password': password,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      password: map['password'],
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : null,
    );
  }
}

// قائمة المستخدمين (محاكاة قاعدة بيانات)
List<User> globalUsers = [
  User(
    id: '1',
    name: 'أحمد',
    phone: '0501234567',
    password: '123456',
    createdAt: DateTime.now(),
  ),
];