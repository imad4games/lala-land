class Translations {
  static Map<String, String> _strings = {};

  static void setLanguage(String languageCode) {
    if (languageCode == 'ar') {
      _strings = {
        'app_name': 'لالا لاند',
        'app_subtitle': 'مدينة الملاهي الذكية',
        'visitor_portal': '🚪 بوابة الزوار',
        'admin_dashboard': '🔐 لوحة الإدارة',
        'games': 'الألعاب',
        'gift_shop': 'متجر الهدايا',
        'media': 'المعرض',
        'price': 'ريال',
        'buy_ticket': 'شراء تذكرة',
        'payment': 'الدفع',
        'cash': 'كاش',
        'card': 'بطاقة',
        'confirm': 'تأكيد الدفع',
        'staff_management': 'إدارة فريق العمل',
        'financial': 'المالية',
        'total_revenue': 'إجمالي الإيرادات',
        'total_visitors': 'عدد الزوار',
        'add_staff': 'إضافة موظف',
        'edit_staff': 'تعديل موظف',
        'delete_staff': 'حذف موظف',
        'attendance': 'تسجيل حضور',
        'leave': 'تسجيل خروج',
        'search': 'بحث...',
        'task': 'المهمة',
        'phone': 'الجوال',
        'shift': 'الفترة',
        'add_game': 'إضافة لعبة',
        'edit_price': 'تعديل السعر',
        'delete_game': 'حذف لعبة',
        'cancel': 'إلغاء',
        'save': 'حفظ',
        'yes': 'نعم',
        'no': 'لا',
        'success': 'تم بنجاح',
        'error': 'حدث خطأ',
      };
    } else {
      _strings = {
        'app_name': 'Lala Land',
        'app_subtitle': 'Smart Amusement Park',
        'visitor_portal': '🚪 Visitor Portal',
        'admin_dashboard': '🔐 Admin Dashboard',
        'games': 'Games',
        'gift_shop': 'Gift Shop',
        'media': 'Media',
        'price': 'SAR',
        'buy_ticket': 'Buy Ticket',
        'payment': 'Payment',
        'cash': 'Cash',
        'card': 'Card',
        'confirm': 'Confirm Payment',
        'staff_management': 'Staff Management',
        'financial': 'Financial',
        'total_revenue': 'Total Revenue',
        'total_visitors': 'Total Visitors',
        'add_staff': 'Add Staff',
        'edit_staff': 'Edit Staff',
        'delete_staff': 'Delete Staff',
        'attendance': 'Check In',
        'leave': 'Check Out',
        'search': 'Search...',
        'task': 'Task',
        'phone': 'Phone',
        'shift': 'Shift',
        'add_game': 'Add Game',
        'edit_price': 'Edit Price',
        'delete_game': 'Delete Game',
        'cancel': 'Cancel',
        'save': 'Save',
        'yes': 'Yes',
        'no': 'No',
        'success': 'Success',
        'error': 'Error',
      };
    }
  }

  static String tr(String key) {
    return _strings[key] ?? key;
  }
}