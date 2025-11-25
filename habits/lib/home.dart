import 'package:flutter/material.dart';
import 'widgets/currency_widget.dart';
import 'widgets/action_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            const Text('Morning, Tyler Durant',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Track your habit',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Icon(Icons.add_circle_outline, size: 26, color: Colors.white),
              ],
            ),
            const SizedBox(height: 20),
            const CurrencyWidget(
              title: 'No cigarettes',
              progressText: '8 / 10',
              progressValue: 0.8,
              textColor: Colors.green,
              checkColor: Colors.green,
              showCheck: true,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Run',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('0 KM', style: TextStyle(fontSize: 16)),
                      Row(
                        children: [
                          ActionButton(icon: Icons.remove_circle_outline, color: Colors.teal),
                          SizedBox(width: 8),
                          ActionButton(icon: Icons.add_circle_outline, color: Colors.teal),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text('10km per day', style: TextStyle(color: Colors.teal)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text('Water',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}