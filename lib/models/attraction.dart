class Attraction {
  final String id;
  String name;
  String description;
  bool isOpen;
  int visitorCount;
  double price;
  final int waitingTime;
  String imageUrl;
  String category;
  int maxCapacity;

  Attraction({
    required this.id,
    required this.name,
    required this.description,
    this.isOpen = true,
    this.visitorCount = 0,
    required this.price,
    this.waitingTime = 0,
    this.imageUrl = 'https://via.placeholder.com/300',
    this.category = 'ألعاب',
    this.maxCapacity = 50,
  });

  double get revenue => visitorCount * price;
  double get occupancyRate => (visitorCount / maxCapacity) * 100;
  
  // دالة النسخ - أضف هذه
  Attraction copy({
    String? id,
    String? name,
    String? description,
    bool? isOpen,
    int? visitorCount,
    double? price,
    int? waitingTime,
    String? imageUrl,
    String? category,
    int? maxCapacity,
  }) {
    return Attraction(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isOpen: isOpen ?? this.isOpen,
      visitorCount: visitorCount ?? this.visitorCount,
      price: price ?? this.price,
      waitingTime: waitingTime ?? this.waitingTime,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      maxCapacity: maxCapacity ?? this.maxCapacity,
    );
  }
}

// البيانات التجريبية
List<Attraction> globalAttractions = [
  Attraction(
    id: '1',
    name: 'القطار السريع',
    description: 'أسرع قطار في المدينة',
    visitorCount: 150,
    price: 45.0,
    waitingTime: 15,
    category: 'مغامرات',
    maxCapacity: 40,
  ),
  Attraction(
    id: '2',
    name: 'بيت الرعب',
    description: 'تحدي الشجعان فقط',
    isOpen: false,
    visitorCount: 80,
    price: 55.0,
    waitingTime: 0,
    category: 'رعب',
    maxCapacity: 20,
  ),
  Attraction(
    id: '3',
    name: 'عجلة فيريس',
    description: 'شاهد المدينة من الأعلى',
    visitorCount: 120,
    price: 30.0,
    waitingTime: 10,
    category: 'عائلية',
    maxCapacity: 60,
  ),
  Attraction(
    id: '4',
    name: 'السفينة الدوارة',
    description: 'مغامرة مثيرة',
    visitorCount: 200,
    price: 50.0,
    waitingTime: 25,
    category: 'مغامرات',
    maxCapacity: 30,
  ),
];