import 'package:flutter/material.dart';
import '../models/staff.dart';
import 'add_edit_staff.dart';

class StaffManager extends StatefulWidget {
  const StaffManager({super.key});

  @override
  State<StaffManager> createState() => _StaffManagerState();
}

class _StaffManagerState extends State<StaffManager> {
  final List<Staff> _staff = List.from(globalStaff);
  String _searchQuery = '';

  List<Staff> get _filteredStaff {
    if (_searchQuery.isEmpty) return _staff;
    return _staff.where((s) =>
        s.name.contains(_searchQuery) ||
        s.role.contains(_searchQuery) ||
        s.currentTask.contains(_searchQuery)).toList();
  }

  void _toggleAttendance(Staff staff) {
    setState(() {
      final index = _staff.indexWhere((s) => s.id == staff.id);
      if (index != -1) {
        _staff[index] = Staff(
          id: staff.id,
          name: staff.name,
          role: staff.role,
          currentTask: staff.currentTask,
          isPresent: !staff.isPresent,
          phone: staff.phone,
          shift: staff.shift,
          hireDate: staff.hireDate,
        );
        globalStaff.clear();
        globalStaff.addAll(_staff);
      }
    });
    //// Vibration.vibrate(duration: 50);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${staff.name} - ${staff.isPresent ? "تم تسجيل الخروج ❌" : "تم تسجيل الحضور ✅"}'),
        backgroundColor: staff.isPresent ? Colors.red : Colors.green,
      ),
    );
  }

  void _deleteStaff(Staff staff) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف موظف'),
        content: Text('هل أنت متأكد من حذف ${staff.name}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _staff.removeWhere((s) => s.id == staff.id);
                globalStaff.clear();
                globalStaff.addAll(_staff);
              });
              Navigator.pop(context);
              //// Vibration.vibrate(duration: 100);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف الموظف بنجاح'), backgroundColor: Colors.orange),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _addStaff(Staff staff) {
    setState(() {
      _staff.add(staff);
      globalStaff.clear();
      globalStaff.addAll(_staff);
    });
  }

  void _editStaff(Staff oldStaff, Staff newStaff) {
    setState(() {
      final index = _staff.indexWhere((s) => s.id == oldStaff.id);
      if (index != -1) {
        _staff[index] = newStaff;
      }
      globalStaff.clear();
      globalStaff.addAll(_staff);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة فريق العمل'),
        backgroundColor: const Color(0xFF6C63FF),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'بحث عن موظف...',
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      body: _filteredStaff.isEmpty
          ? const Center(child: Text('لا يوجد موظفين'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredStaff.length,
              itemBuilder: (context, index) {
                final staff = _filteredStaff[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: staff.isPresent ? Colors.green : Colors.grey,
                      child: Text(staff.name[0], style: const TextStyle(color: Colors.white)),
                    ),
                    title: Text(staff.name),
                    subtitle: Text('${staff.role} - ${staff.shift}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddEditStaffScreen(
                                  staff: staff,
                                  onSave: (newStaff) => _editStaff(staff, newStaff),
                                ),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteStaff(staff),
                        ),
                      ],
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow(Icons.task, 'المهمة', staff.currentTask),
                            const SizedBox(height: 8),
                            _buildInfoRow(Icons.phone, 'الجوال', staff.phone),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _toggleAttendance(staff),
                                    icon: Icon(staff.isPresent ? Icons.logout : Icons.login),
                                    label: Text(staff.isPresent ? 'تسجيل خروج' : 'تسجيل حضور'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: staff.isPresent ? Colors.red : Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditStaffScreen(
                onSave: _addStaff,
              ),
            ),
          );
        },
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF6C63FF)),
        const SizedBox(width: 8),
        Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 8),
        Expanded(child: Text(value)),
      ],
    );
  }
}