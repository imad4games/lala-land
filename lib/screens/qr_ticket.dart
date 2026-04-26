import 'package:flutter/material.dart';

class QRTicketScreen extends StatelessWidget {
  final String ticketId;
  final String attractionName;
  final double price;
  final DateTime purchaseTime;

  const QRTicketScreen({
    super.key,
    required this.ticketId,
    required this.attractionName,
    required this.price,
    required this.purchaseTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تذكرتك الرقمية'),
        backgroundColor: const Color(0xFF6A4E9A),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A4E9A), Color(0xFFFFD700)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  color: Colors.white,
                  child: Column(
                    children: [
                      const Icon(Icons.qr_code, size: 150, color: Colors.black),
                      const SizedBox(height: 10),
                      Text(
                        ticketId,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                margin: const EdgeInsets.all(20),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        attractionName,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6A4E9A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$price ريال',
                        style: const TextStyle(fontSize: 20, color: Colors.green),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'التاريخ: ${purchaseTime.day}/${purchaseTime.month}/${purchaseTime.year}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        'الوقت: ${purchaseTime.hour}:${purchaseTime.minute}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم نسخ الرمز بنجاح')),
                              );
                            },
                            icon: const Icon(Icons.copy),
                            label: const Text('نسخ الرمز'),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.check),
                            label: const Text('تم'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info, color: Colors.orange),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'اعرض هذا الرمز عند بوابة الدخول للموظف',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}