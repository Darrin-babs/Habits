import 'package:flutter/material.dart';

class CurrencyWidget extends StatelessWidget {
  final String title;
  final String progressText;
  final double progressValue;
  final Color textColor;
  final Color? checkColor;
  final bool showCheck;

  const CurrencyWidget({
    super.key,
    required this.title,
    required this.progressText,
    required this.progressValue,
    required this.textColor,
    this.checkColor,
    this.showCheck = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              if (showCheck && checkColor != null)
                Icon(Icons.check_circle, color: checkColor, size: 22),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progressValue,
            backgroundColor: textColor.withOpacity(0.2),
            color: textColor,
            minHeight: 6,
          ),
          const SizedBox(height: 6),
          Text(progressText, style: TextStyle(color: textColor)),
        ],
      ),
    );
  }
}