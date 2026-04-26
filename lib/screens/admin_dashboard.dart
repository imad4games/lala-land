import 'package:flutter/material.dart';
import '../models/attraction.dart';
import '../core/constants/app_colors.dart';
import 'staff_manager.dart';
import 'attraction_manager.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;
  double _totalRevenue = 0;
  int _totalVisitors = 0;

  @override
  void initState() {
    super.initState();
    _calculateStats();
  }

  void _calculateStats() {
    _totalRevenue = globalAttractions.fold(0.0, (sum, item) => sum + item.revenue);
    _totalVisitors = globalAttractions.fold(0, (sum, item) => sum + item.visitorCount);
  }

  void _refreshStats() {
    setState(() {
      _calculateStats();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الإدارة'),
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshStats,
            tooltip: 'تحديث',
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildFinanceTab(),
          const StaffManager(),
          const AttractionManager(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
            if (index == 0) _calculateStats();
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'المالية'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'الموظفين'),
          BottomNavigationBarItem(icon: Icon(Icons.toys), label: 'الألعاب'),
        ],
      ),
    );
  }

  Widget _buildFinanceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.account_balance_wallet, size: 60, color: Colors.white),
                  const SizedBox(height: 16),
                  const Text(
                    'إجمالي الإيرادات',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_totalRevenue.toStringAsFixed(2)} ريال',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem('🎮 عدد الألعاب', globalAttractions.length),
                      _buildStatItem('👥 عدد الزوار', _totalVisitors),
                      _buildStatItem('📊 متوسط الإيرادات', 
                          '${(_totalRevenue / globalAttractions.length).toStringAsFixed(1)} ريال'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📊 تفاصيل الإيرادات',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  // تم إزالة ListView المؤقتة لتجنب الأخطاء
                  SizedBox(height: 10),
                  Text('سيتم إضافة التفاصيل قريباً...'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, dynamic value) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.white70),
        ),
      ],
    );
  }
}