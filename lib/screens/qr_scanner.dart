import 'package:flutter/material.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final TextEditingController _qrController = TextEditingController();

  void _validateTicket() {
    String code = _qrController.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال رمز التذكرة')),
      );
      return;
    }

    //// Vibration.vibrate(duration: 200);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('✅ تذكرة صالحة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🎢 اللعبة: ${code.split('-')[0]}'),
            const SizedBox(height: 5),
            Text('🆔 الرقم: $code'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.green.withValues(alpha: 0.1),
              child: const Text(
                'مرحباً بك! استمتع بوقتك 🌟',
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _qrController.clear();
            },
            child: const Text('مسح آخر'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدخال رمز التذكرة'),
        backgroundColor: const Color(0xFF6A4E9A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFF6A4E9A).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.qr_code_scanner,
                size: 80,
                color: Color(0xFF6A4E9A),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'أدخل رمز التذكرة',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _qrController,
              decoration: InputDecoration(
                labelText: 'رمز التذكرة',
                hintText: 'مثال: قطار-12345',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.qr_code),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _validateTicket,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A4E9A),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('تحقق من التذكرة'),
            ),
          ],
        ),
      ),
    );
  }
}