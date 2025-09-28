import 'package:flutter/material.dart';

class BibleWidget extends StatelessWidget {
  final String verse;
  final String reference;

  const BibleWidget({
    super.key,
    required this.verse,
    required this.reference,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F2), // soft cream background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBCAAA4), width: 1), // light brown stroke
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Verse Text
          Text(
            verse,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037), // deep brown
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),

          // Reference Text
          Text(
            reference,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Color(0xFF8D6E63), // soft brown
            ),
          ),
        ],
      ),
    );
  }
}
