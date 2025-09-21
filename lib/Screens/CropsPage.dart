import 'package:flutter/material.dart';

class CropsPage extends StatefulWidget {
  const CropsPage({super.key});

  @override
  State<CropsPage> createState() => _CropsPageState();
}

class _CropsPageState extends State<CropsPage> {
  bool motorOn = false; // Motor state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crops"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Crop History
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("🌱 Crop History"),
                  const SizedBox(height: 8),
                  _infoRow("Planting Date:", "March 15, 2024"),
                  _infoRow("Crop Age:", "45 days"),
                  _infoRow("Expected Harvest:", "August 15, 2024"),
                  _infoRow("Current Stage:", "Vegetative Growth",
                      valueColor: Colors.brown),
                ],
              ),
            ),

            // Soil Health Report
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("🧪 Soil Health Report"),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _boxInfo("pH Level", "6.5\nOptimal", Colors.green),
                      _boxInfo("Last Tested", "2 weeks ago", Colors.black),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _nutrientRow("Nitrogen (N)", "Medium"),
                  _nutrientRow("Phosphorus (P)", "High"),
                  _nutrientRow("Potassium (K)", "Medium"),
                ],
              ),
            ),

            // Smart Irrigation
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("💧 Smart Irrigation"),
                  const SizedBox(height: 8),
                  _infoRow("Motor Status:", motorOn ? "Running" : "Stopped"),
                  _infoRow("Last Watered:", "2 hours ago"),
                  _infoRow("Next Watering:", "In 4 hours",
                      valueColor: Colors.orange),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.75,
                          backgroundColor: Colors.brown.shade200,
                          color: Colors.green,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text("75%"),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: motorOn ? Colors.red : Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        motorOn = !motorOn;
                      });
                    },
                    child: Text(motorOn ? "Stop Motor" : "Start Motor"),
                  ),
                ],
              ),
            ),

            // Fertilizer Usage Log
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("🧴 Fertilizer Usage Log"),
                  const SizedBox(height: 10),
                  _fertilizerItem("Urea", "3 days ago", "In 7 days", "10 bags"),
                  _fertilizerItem("SSP", "1 week ago", "In 14 days", "3 bags"),
                  _fertilizerItem("Potash", "10 days ago", "In 20 days", "2 bags"),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text("Add Fertilizer Application"),
                  ),
                ],
              ),
            ),

            // Pest & Disease Status
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("🐞 Pest & Disease Status"),
                  const SizedBox(height: 8),
                  _pestItem("Aphids", "Medium", "Active", "Neem oil spray"),
                  _pestItem("Leaf spots", "Low", "Monitoring",
                      "Fungicide application"),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.report_problem, color: Colors.red),
                    label: const Text("Report New Issue"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Widgets
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _infoRow(String label, String value,
      {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 15)),
          Text(value, style: TextStyle(fontSize: 15, color: valueColor)),
        ],
      ),
    );
  }

  Widget _nutrientRow(String nutrient, String level) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(nutrient),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.brown.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child:
            Text(level, style: const TextStyle(color: Colors.brown)),
          ),
        ],
      ),
    );
  }

  Widget _fertilizerItem(
      String name, String last, String next, String qty) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Last applied: $last"),
                Text("Next application: $next",
                    style: const TextStyle(color: Colors.orange)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(qty),
          ),
        ],
      ),
    );
  }

  Widget _pestItem(
      String name, String level, String status, String treatment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: level == "Medium"
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(level,
                        style: TextStyle(
                            color: level == "Medium"
                                ? Colors.green
                                : Colors.orange)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(status),
                  ),
                ],
              ),
            ],
          ),
          Text("Treatment: $treatment"),
        ],
      ),
    );
  }
}

// Small Info Box Widget
class _boxInfo extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _boxInfo(this.title, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color)),
          ],
        ),
      ),
    );
  }
}



