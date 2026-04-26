import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  final String itemName;
  final double amount;
  final VoidCallback onSuccess;
  
  const PaymentScreen({
    super.key,
    required this.itemName,
    required this.amount,
    required this.onSuccess,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _paymentMethod = 'cash';

  void _processPayment() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(_paymentMethod == 'cash' ? '💰 الدفع نقداً' : '💳 الدفع الإلكتروني'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, size: 60, color: Colors.green),
            const SizedBox(height: 10),
            Text('تم دفع ${widget.amount.toStringAsFixed(2)} ريال بنجاح!'),
            const SizedBox(height: 10),
            Text('المنتج: ${widget.itemName}'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              widget.onSuccess();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: const Text('تم'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الدفع'),
        backgroundColor: const Color(0xFF6A4E9A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.shopping_cart, size: 50, color: Color(0xFF6A4E9A)),
                    const SizedBox(height: 10),
                    Text(
                      widget.itemName,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${widget.amount.toStringAsFixed(2)} ريال',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'اختر طريقة الدفع:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildPaymentMethod(
                    icon: Icons.money,
                    label: 'كاش',
                    method: 'cash',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildPaymentMethod(
                    icon: Icons.credit_card,
                    label: 'بطاقة',
                    method: 'card',
                    color: const Color(0xFF6A4E9A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _processPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A4E9A),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'تأكيد الدفع',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethod({
    required IconData icon,
    required String label,
    required String method,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _paymentMethod = method;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: _paymentMethod == method ? color.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
          border: Border.all(
            color: _paymentMethod == method ? color : Colors.grey,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: _paymentMethod == method ? color : Colors.grey),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: _paymentMethod == method ? color : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}