import 'package:flutter/material.dart';

class Gift {
  final String id;
  final String name;
  final double price;
  final IconData icon;
  int stock;

  Gift({
    required this.id,
    required this.name,
    required this.price,
    required this.icon,
    this.stock = 50,
  });
}

List<Gift> gifts = [
  Gift(id: '1', name: 'دب قطني', price: 15.0, icon: Icons.toys, stock: 20),
  Gift(id: '2', name: 'قبعة لالا', price: 10.0, icon: Icons.theater_comedy, stock: 15),
  Gift(id: '3', name: 'بالونات', price: 5.0, icon: Icons.lightbulb, stock: 30),
  Gift(id: '4', name: 'تيشيرت لالا', price: 35.0, icon: Icons.checkroom, stock: 10),
];