import 'package:flutter/material.dart';

class FertilizersPage extends StatelessWidget {
  const FertilizersPage({super.key});

  Widget buildFertilizerCard(
      String name,
      String nutrient,
      String quantity,
      String time,
      String method,
      Color nutrientColor,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Nutrient tag
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: nutrientColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    nutrient,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Quantity & Time row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                    children: [
                      const TextSpan(
                        text: "Quantity: ",
                        style: TextStyle(color: Colors.black54),
                      ),
                      TextSpan(
                        text: quantity,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                    children: [
                      const TextSpan(
                        text: "Best Time: ",
                        style: TextStyle(color: Colors.black54),
                      ),
                      TextSpan(
                        text: time,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Application method
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black87, fontSize: 14),
                children: [
                  const TextSpan(
                    text: "Application Method: ",
                    style: TextStyle(color: Colors.black54),
                  ),
                  TextSpan(
                    text: method,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Buttons row
            Row(
              children: [
                _actionButtonWatch(),
                const SizedBox(width: 12),
                Flexible(child: _actionButtonMark()),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _actionButtonWatch() {
    return Expanded(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F1EE),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: const Color(0xFF3E5760).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Icon(Icons.play_arrow, size: 14, color: Color(0xFF436271)),
              ),
              const SizedBox(width: 8),
              const Text(
                'Watch Tutorial',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionButtonMark() {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF93C47D),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Icon(Icons.check, size: 14, color: Colors.white),
            ),
            const SizedBox(width: 8),
            const Text(
              'Mark Applied',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 16),
        Center(
          child: Column(
            children: const [
              Text(
                "Fertilizer Guidance",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                "Customized recommendations for your crop",
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        buildFertilizerCard(
          "Urea",
          "Nitrogen",
          "25 kg per acre",
          "Early morning",
          "Broadcasting",
          Colors.brown,
        ),
        buildFertilizerCard(
          "SSP (Single Super Phosphate)",
          "Phosphorus",
          "20 kg per acre",
          "Before irrigation",
          "Soil incorporation",
          Colors.orange,
        ),
        buildFertilizerCard(
          "Muriate of Potash",
          "Potassium",
          "15 kg per acre",
          "Evening",
          "Side dressing",
          Colors.amber.shade700,
        ),
      ],
    );
  }
}
