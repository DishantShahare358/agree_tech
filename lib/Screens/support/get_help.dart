import 'package:flutter/material.dart';

class GetHelpPage extends StatelessWidget {
  const GetHelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Upload Image Box
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Icon(Icons.camera_alt, size: 40, color: Colors.grey),
                const SizedBox(height: 8),
                const Text("Take or upload a photo of your crop issue"),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.upload_file),
                  label: const Text("Upload Image"),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Describe Issue
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Describe Your Issue",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Describe your farming issue in detail...",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text("Submit Issue"),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Quick Contact
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Quick Contact",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ListTile(
                  leading: const Icon(Icons.whatshot, color: Colors.green),
                  title: const Text("WhatsApp Support"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.phone, color: Colors.blue),
                  title: const Text("Call Helpline: 1800-FARM-HELP"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.email, color: Colors.purple),
                  title: const Text("support@farmassistant.com"),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
