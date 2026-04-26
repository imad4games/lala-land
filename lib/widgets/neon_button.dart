import 'package:flutter/material.dart';

class NeonButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData icon;
  
  const NeonButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(200, 60),
          backgroundColor: Colors.transparent,
          shadowColor: const Color(0xFF6A4E9A),
          elevation: 10,
        ),
      ),
    );
  }
}