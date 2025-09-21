import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../Authentication/auth_switcher.dart';
import '../Authentication/authservices.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _pickedImage;

  final double ndvi = 0.65;
  final int cropAgeDays = 45;
  final String stage = "Vegetative Growth";

  final List<Map<String, dynamic>> alerts = [
    {'text': 'Time to water your crops', 'urgent': true},
    {'text': 'Apply NPK fertilizer today', 'urgent': false},
    {'text': 'Check for aphids on leaves', 'urgent': true},
  ];

  final List<Map<String, dynamic>> timelineSteps = [
    {'icon': Icons.spa, 'label': 'Planting'},
    {'icon': Icons.eco, 'label': 'Germination'},
    {'icon': Icons.agriculture, 'label': 'Tillering'},
    {'icon': Icons.local_florist, 'label': 'Flowering'},
    {'icon': Icons.food_bank, 'label': 'Harvest'},
  ];
  final List<bool> timelineActive = [true, true, false, false, false];

  void _showProfileDialog(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_circle, size: 60, color: Colors.green.shade700),
            const SizedBox(height: 10),
            Text(
              user?.email ?? "No Email",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await AuthServices().logout();
              Navigator.of(context).pop();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const AuthSwitcher(startWithLogin: true),
                ),
                    (route) => false,
              );
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF5F4F3);
    final cardColor = Colors.white;
    final accentGreen = Colors.green.shade700;
    final ndviProgress = (ndvi + 1) / 2;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: accentGreen,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showProfileDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔔 Alerts Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF8D9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEDD78B)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.notifications_none),
                        SizedBox(width: 8),
                        Text("Today's Alerts",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...alerts.map((a) {
                      return Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 14),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 3,
                                offset: Offset(0, 2))
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(a['text'],
                                style: const TextStyle(fontSize: 14)),
                            if (a['urgent'])
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade400,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Text("Urgent",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600)),
                              )
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// 🌱 Crop Info (Vertical Layout)
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.grass, color: Colors.green, size: 28),
                          const SizedBox(height: 8),
                          const Text(
                            "Crop Age",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "$cropAgeDays days",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.show_chart, color: Colors.red, size: 28),
                          const SizedBox(height: 8),
                          const Text(
                            "Stage",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stage,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// 📊 Growth Health Monitor
              _growthHealthCard(accentGreen, cardColor, ndviProgress),

              const SizedBox(height: 16),

              /// 🗺 Field Health Map
              _fieldHealthMap(cardColor),

              const SizedBox(height: 16),

              /// 🌾 Buttons Row
              Row(
                children: [
                  Expanded(
                    child: _flatButton(
                        "Crop Details", Icons.energy_savings_leaf_outlined, Colors.green),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _flatButton(
                        "Action Plan", Icons.schedule, Colors.brown.shade500),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// ⏳ Crop Progress Timeline
              _cropProgressTimeline(cardColor),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Small Info Row
  Widget _smallInfoRow(String title, String value, IconData icon) {
    return Row(
      children: [
        CircleAvatar(
            backgroundColor: Colors.green.shade50,
            child: Icon(icon, color: Colors.green.shade700)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: const TextStyle(fontSize: 14, color: Colors.black54)),
          const SizedBox(height: 6),
          Text(value,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ]),
      ],
    );
  }

  /// 🔹 Growth Health Monitor Card
  Widget _growthHealthCard(
      Color accentGreen, Color cardColor, double ndviProgress) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.spa, color: accentGreen),
            const SizedBox(width: 8),
            const Expanded(
                child: Text("Growth Health Monitor (NDVI)",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            CircleAvatar(
                radius: 28,
                backgroundColor: accentGreen.withOpacity(0.12),
                child: Icon(Icons.check_circle, color: accentGreen, size: 30)),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(ndvi.toStringAsFixed(2),
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: accentGreen)),
              const SizedBox(height: 4),
              Text("Healthy",
                  style: TextStyle(
                      color: accentGreen, fontWeight: FontWeight.w600)),
            ]),
            const Spacer(),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: const [
              Text("Range: -1 to +1",
                  style: TextStyle(fontSize: 12, color: Colors.black54)),
              SizedBox(height: 6),
              Text("Updated 2 hours ago",
                  style: TextStyle(fontSize: 12, color: Colors.black38)),
            ]),
          ]),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              minHeight: 14,
              value: ndviProgress.clamp(0.0, 1.0),
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(accentGreen),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Poor (-1)", style: TextStyle(color: Colors.black54)),
                  Text("Bare (0)", style: TextStyle(color: Colors.black54)),
                  Text("Healthy (+1)",
                      style: TextStyle(color: Colors.black54)),
                ]),
          ),
        ],
      ),
    );
  }

  /// 🔹 Field Health Map
  Widget _fieldHealthMap(Color cardColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text("Field Health Map",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF0EDED),
              borderRadius: BorderRadius.circular(12),
            ),
            child: _pickedImage == null
                ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.location_on_outlined,
                      size: 36, color: Colors.black45),
                  SizedBox(height: 10),
                  Text("Satellite imagery loading...",
                      style: TextStyle(color: Colors.black45)),
                  SizedBox(height: 6),
                  Text("Field health heatmap will appear here",
                      style: TextStyle(color: Colors.black38)),
                ])
                : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(_pickedImage!.path),
                    fit: BoxFit.cover)),
          ),
        ),
        const SizedBox(height: 10),
        Row(children: [
          ElevatedButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.photo_library_outlined, color: Colors.white),
            label: const Text("Choose image",style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade600,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
          ),
          const SizedBox(width: 12),
          TextButton(onPressed: () {}, child: const Text("Open in map",style: TextStyle(color: Colors.green))),
        ])
      ]),
    );
  }

  /// 🔹 Flat Button (Crop Details, Action Plan)
  Widget _flatButton(String text, IconData icon, Color color) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
      label: Text(text,style: const TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(180, 70), // width: 180, height: 60
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }


  /// 🔹 Crop Progress Timeline
  Widget _cropProgressTimeline(Color cardColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text("Crop Progress Timeline",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: buildTimelineWidgets()),
        ),
      ]),
    );
  }

  List<Widget> buildTimelineWidgets() {
    final List<Widget> widgets = [];
    for (int i = 0; i < timelineSteps.length; i++) {
      final step = timelineSteps[i];
      final active = timelineActive.length > i ? timelineActive[i] : false;

      widgets.add(Column(children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: active ? Colors.green.shade600 : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
                color: active ? Colors.green.shade600 : Colors.grey.shade300,
                width: 1.5),
          ),
          child:
          Icon(step['icon'], color: active ? Colors.white : Colors.black54),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 84,
          child: Text(step['label'],
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 12,
                  color: active ? Colors.black87 : Colors.black45,
                  fontWeight: FontWeight.w600)),
        )
      ]));

      if (i != timelineSteps.length - 1) {
        final nextActive =
        (timelineActive.length > i + 1) ? timelineActive[i + 1] : false;
        widgets.add(Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: 48,
          height: 4,
          decoration: BoxDecoration(
            color: (active && nextActive)
                ? Colors.green.shade600
                : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        ));
      }
    }
    return widgets;
  }
}
