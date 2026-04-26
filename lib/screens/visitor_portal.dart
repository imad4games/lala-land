import 'package:flutter/material.dart';
import '../models/attraction.dart';

class VisitorPortal extends StatefulWidget {
  final String userName;
  const VisitorPortal({super.key, this.userName = 'زائر'});

  @override
  State<VisitorPortal> createState() => _VisitorPortalState();
}

class _VisitorPortalState extends State<VisitorPortal> {
  int _selectedTab = 0;

  void _buyTicket(Attraction attraction) {
    if (!attraction.isOpen) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('⚠️ هذه اللعبة مغلقة حالياً')),
      );
      return;
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎫 تم شراء تذكرة ${attraction.name} بنجاح!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بوابة الزوار'),
        backgroundColor: const Color(0xFF6C63FF),
        actions: [
          // عرض اسم المستخدم
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.person, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  widget.userName,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _selectedTab == 0
          ? _buildGamesTab()
          : _selectedTab == 1
              ? _buildGiftsTab()
              : _buildMediaTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6C63FF),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.sports_esports), label: 'الألعاب'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'المتجر'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: 'المعرض'),
        ],
      ),
    );
  }

  Widget _buildGamesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: globalAttractions.length,
      itemBuilder: (context, index) {
        final game = globalAttractions[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(Icons.sports_esports, size: 40, color: game.isOpen ? const Color(0xFF6C63FF) : Colors.grey),
            title: Text(
              game.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(game.description),
                const SizedBox(height: 4),
                Text(
                  'السعر: ${game.price} ريال | انتظار: ${game.waitingTime} دقيقة',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            trailing: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: game.isOpen ? Colors.green : Colors.red,
              ),
            ),
            onTap: () => _buyTicket(game),
          ),
        );
      },
    );
  }

  Widget _buildGiftsTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag, size: 80, color: Color(0xFF6C63FF)),
          SizedBox(height: 16),
          Text('متجر الهدايا', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('سيتم إضافة المنتجات قريباً', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildMediaTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo_library, size: 80, color: Color(0xFF6C63FF)),
          SizedBox(height: 16),
          Text('📷 معرض الصور والفيديوهات', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('سيتم إضافة الميزة قريباً', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}