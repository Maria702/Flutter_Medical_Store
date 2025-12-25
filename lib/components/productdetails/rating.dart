import 'package:flutter/material.dart';

class RatingBreakdown extends StatelessWidget {
  const RatingBreakdown({super.key});

  final List<Map<String, dynamic>> ratings = const [
    {'stars': 4, 'percent': 0.67},
    {'stars': 4, 'percent': 0.20},
    {'stars': 3, 'percent': 0.07},
    {'stars': 2, 'percent': 0.00},
    {'stars': 1, 'percent': 0.02},
  ];

  @override
  Widget build(BuildContext context) {
    const double maxBarWidth = 120;

    return Padding(
      padding: const EdgeInsets.only(left: 65),
      child: Column(
        children: ratings.map((rating) {
          final stars = rating['stars'] as int;
          final percent = rating['percent'] as double;
          final percentDisplay = (percent * 100).toInt();

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                // Star count and star icon
                Text('$stars ', style: const TextStyle(fontSize: 16)),
                const Icon(Icons.star, size: 18, color: Colors.amber),
                const SizedBox(width: 8),

                Stack(
                  children: [
                    Container(
                      width: maxBarWidth,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      width: maxBarWidth * percent,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 8),

                Text(
                  '$percentDisplay%',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
