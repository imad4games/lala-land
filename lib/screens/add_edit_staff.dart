import 'package:flutter/material.dart';
import '../models/staff.dart';

class AddEditStaffScreen extends StatefulWidget {
  final Staff? staff;
  final Function(Staff) onSave;

  const AddEditStaffScreen({super.key, this.staff, required this.onSave});

  @override
  State<AddEditStaffScreen> createState() => _AddEditStaffScreenState();
}

class _AddEditStaffScreenState extends State<AddEditStaffScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _taskController;
  late TextEditingController _phoneController;
  late String _selectedShift;
  late String _selectedRole;

  final List<String> _roles = [
    'مشرف ألعاب',
    'خدمة عملاء',
    'صيانة',
    'كاشير',
    'مرشد',
    'أمن',
    'نظافة',
  ];

  final List<String> _shifts = ['صباحي', 'مسائي', 'ليلي'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.staff?.name ?? '');
    _taskController = TextEditingController(text: widget.staff?.currentTask ?? '');
    _phoneController = TextEditingController(text: widget.staff?.phone ?? '');
    _selectedShift = widget.staff?.shift ?? 'صباحي';
    _selectedRole = widget.staff?.role ?? 'مشرف ألعاب';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _taskController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveStaff() {
    if (_formKey.currentState!.validate()) {
      
      final staff = Staff(
        id: widget.staff?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        role: _selectedRole,
        currentTask: _taskController.text,
        isPresent: widget.staff?.isPresent ?? true,
        phone: _phoneController.text,
        shift: _selectedShift,
        hireDate: widget.staff?.hireDate ?? DateTime.now(),
      );
      
      widget.onSave(staff);
      Navigator.pop(context);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.staff == null ? '✅ تم إضافة الموظف بنجاح' : '✅ تم تعديل الموظف بنجاح'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.staff == null ? '➕ إضافة موظف جديد' : '✏️ تعديل موظف'),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildTextField(_nameController, 'الاسم الكامل', Icons.person),
            const SizedBox(height: 16),
            
            _buildDropdown(_selectedRole, _roles, 'الوظيفة', Icons.work),
            const SizedBox(height: 16),
            
            _buildTextField(_taskController, 'المهمة الحالية', Icons.task),
            const SizedBox(height: 16),
            
            _buildTextField(_phoneController, 'رقم الجوال', Icons.phone, TextInputType.phone),
            const SizedBox(height: 16),
            
            _buildDropdown(_selectedShift, _shifts, 'الفترة', Icons.access_time),
            const SizedBox(height: 24),
            
            ElevatedButton(
              onPressed: _saveStaff,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                widget.staff == null ? 'إضافة موظف' : 'حفظ التعديلات',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      [TextInputType? keyboardType]) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'الرجاء إدخال $label';
        }
        return null;
      },
    );
  }

  Widget _buildDropdown<T>(T value, List<T> items, String label, IconData icon) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(item.toString()),
        );
      }).toList(),
      onChanged: (newValue) {
        setState(() {
          if (newValue != null) {
            if (items == _roles) {
              _selectedRole = newValue as String;
            } else {
              _selectedShift = newValue as String;
            }
          }
        });
      },
    );
  }
}