import 'package:flutter/material.dart';
import '../models/attraction.dart';
import '../core/constants/app_colors.dart';

class AttractionManager extends StatefulWidget {
  const AttractionManager({super.key});

  @override
  State<AttractionManager> createState() => _AttractionManagerState();
}

class _AttractionManagerState extends State<AttractionManager> {
  final List<Attraction> _attractions = List.from(globalAttractions);
  
  void _toggleAttraction(Attraction attraction) {
    setState(() {
      final index = _attractions.indexWhere((a) => a.id == attraction.id);
      if (index != -1) {
        _attractions[index] = attraction.copy(isOpen: !attraction.isOpen);
      }
      globalAttractions.clear();
      globalAttractions.addAll(_attractions);
    });
    //// Vibration.vibrate(duration: 50);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${attraction.name} أصبحت ${attraction.isOpen ? "مغلقة ❌" : "مفتوحة ✅"}'),
        backgroundColor: attraction.isOpen ? Colors.red : Colors.green,
      ),
    );
  }
  
  void _editPrice(Attraction attraction) {
    TextEditingController priceController = TextEditingController(text: attraction.price.toString());
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تعديل سعر - ${attraction.name}'),
        content: TextField(
          controller: priceController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'السعر الجديد (ريال)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              final double? newPrice = double.tryParse(priceController.text);
              if (newPrice != null && newPrice > 0) {
                setState(() {
                  final index = _attractions.indexWhere((a) => a.id == attraction.id);
                  if (index != -1) {
                    _attractions[index] = attraction.copy(price: newPrice);
                  }
                  globalAttractions.clear();
                  globalAttractions.addAll(_attractions);
                });
                Navigator.pop(context);
                //// Vibration.vibrate(duration: 50);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تحديث السعر بنجاح'), backgroundColor: Colors.green),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('يرجى إدخال سعر صالح'), backgroundColor: Colors.red),
                );
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
  
  void _addAttraction() {
    TextEditingController nameController = TextEditingController();
    TextEditingController priceController = TextEditingController();
    TextEditingController descriptionController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('➕ إضافة لعبة جديدة'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'اسم اللعبة',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'الوصف',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'السعر (ريال)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && priceController.text.isNotEmpty) {
                final newAttraction = Attraction(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  description: descriptionController.text,
                  price: double.parse(priceController.text),
                );
                setState(() {
                  _attractions.add(newAttraction);
                  globalAttractions.clear();
                  globalAttractions.addAll(_attractions);
                });
                Navigator.pop(context);
                //// Vibration.vibrate(duration: 100);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('✅ تم إضافة اللعبة بنجاح'), backgroundColor: Colors.green),
                );
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }
  
  void _deleteAttraction(Attraction attraction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف لعبة'),
        content: Text('هل أنت متأكد من حذف ${attraction.name}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _attractions.removeWhere((a) => a.id == attraction.id);
                globalAttractions.clear();
                globalAttractions.addAll(_attractions);
              });
              Navigator.pop(context);
             //// Vibration.vibrate(duration: 100);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف اللعبة'), backgroundColor: Colors.orange),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الألعاب'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _attractions.length,
        itemBuilder: (context, index) {
          final attraction = _attractions[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                Icons.check_circle,
                color: attraction.isOpen ? Colors.green : Colors.red,
                size: 30,
              ),
              title: Text(attraction.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(attraction.description),
                  const SizedBox(height: 4),
                  Text(
                    'السعر: ${attraction.price} ريال | الزوار: ${attraction.visitorCount}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.price_change, color: Colors.orange),
                    onPressed: () => _editPrice(attraction),
                    tooltip: 'تعديل السعر',
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteAttraction(attraction),
                    tooltip: 'حذف',
                  ),
                  Switch(
                    value: attraction.isOpen,
                    onChanged: (_) => _toggleAttraction(attraction),
                    activeTrackColor: Colors.green,
                    inactiveTrackColor: Colors.grey,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAttraction,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}