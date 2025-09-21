import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../main.dart'; // ✅ Import AuthGate from your app

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  double progress = 0.0;
  bool showContent = false;
  late Timer progressTimer;
  String loadingText = 'Initializing farm systems...';

  // Colors to match React splash design
  final Color farmSky = const Color(0xFFE0F7FA);
  final Color farmGreen = const Color(0xFF4CAF50);
  final Color farmGreenLight = const Color(0xFFC8E6C9);
  final Color farmGreenDark = const Color(0xFF388E3C);
  final Color farmYellow = const Color(0xFFFFEB3B);
  final Color farmBlue = const Color(0xFF2196F3);
  final Color farmEarth = const Color(0xFF795548);
  final Color foreground = const Color(0xFF212121);
  final Color mutedForeground = const Color(0xFF757575);

  @override
  void initState() {
    super.initState();

    // Fade-in content
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() => showContent = true);
    });

    // Progress animation
    progressTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        if (progress >= 100) {
          timer.cancel();
          Future.delayed(const Duration(milliseconds: 100), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const AuthGate()),
            );
          });
        } else {
          progress += 2;

          if (progress < 30) {
            loadingText = 'Initializing farm systems...';
          } else if (progress < 60) {
            loadingText = 'Loading crop data...';
          } else if (progress < 90) {
            loadingText = 'Preparing dashboard...';
          } else {
            loadingText = 'Almost ready!';
          }
        }
      });
    });
  }

  @override
  void dispose() {
    progressTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [farmSky, Colors.white, farmGreenLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Farming background image
          Positioned.fill(
            child: Opacity(
              opacity: 0.2,
              child: Image.asset(
                "assets/images/splash_img.png", // ✅ add in pubspec.yaml
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Green-earth overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [farmGreen.withOpacity(0.3), farmEarth.withOpacity(0.3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),

          // Animated floating icons
          Positioned(
            top: screen.height * 0.25,
            left: screen.width * 0.25,
            child: AnimatedBounce(
              delay: 1000,
              child: Icon(LucideIcons.leaf,
                  size: 32, color: farmGreen.withOpacity(0.3)),
            ),
          ),
          Positioned(
            top: screen.height * 0.33,
            right: screen.width * 0.33,
            child: AnimatedPulse(
              delay: 2000,
              child: Icon(LucideIcons.sun,
                  size: 48, color: farmYellow.withOpacity(0.4)),
            ),
          ),
          Positioned(
            bottom: screen.height * 0.33,
            left: screen.width * 0.33,
            child: AnimatedBounce(
              delay: 3000,
              child: Icon(LucideIcons.droplets,
                  size: 24, color: farmBlue.withOpacity(0.3)),
            ),
          ),

          // Floating particles
          ...List.generate(20, (i) {
            final random = Random(i);
            return Positioned(
              left: random.nextDouble() * screen.width,
              top: random.nextDouble() * screen.height,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: farmGreen.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),

          // Main animated content
          Center(
            child: AnimatedOpacity(
              opacity: showContent ? 1 : 0,
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOut,
                transform: Matrix4.translationValues(0, showContent ? 0 : 32, 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo with glow
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [farmGreen, farmGreenDark],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: farmGreen.withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),
                        Icon(LucideIcons.sprout,
                            size: 48, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Title + tagline
                    Text(
                      "FarmSmart",
                      style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: foreground),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Smart Farming Solutions for the Future",
                      style: TextStyle(fontSize: 16, color: mutedForeground),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),

                    // Progress bar
                    SizedBox(
                      width: 256,
                      child: Column(
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: mutedForeground.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: (progress / 100) * 256,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [farmGreen, farmGreenLight],
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            loadingText,
                            style: TextStyle(fontSize: 14, color: mutedForeground),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Features row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        _FeatureItem(
                          icon: LucideIcons.sprout,
                          color: Color(0xFF4CAF50),
                          label: "Crop Monitor",
                        ),
                        SizedBox(width: 24),
                        _FeatureItem(
                          icon: LucideIcons.droplets,
                          color: Color(0xFF2196F3),
                          label: "Irrigation",
                        ),
                        SizedBox(width: 24),
                        _FeatureItem(
                          icon: LucideIcons.sun,
                          color: Color(0xFFFFEB3B),
                          label: "Weather",
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 Features glass-style widget
class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;

  const _FeatureItem(
      {required this.icon, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 30, color: color),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 15,fontWeight: FontWeight.w500, color: Colors.blueGrey)),
      ],
    );
  }
}

// 🔹 Bounce animation
class AnimatedBounce extends StatefulWidget {
  final Widget child;
  final int delay;
  const AnimatedBounce({super.key, required this.child, required this.delay});
  @override
  State<AnimatedBounce> createState() => _AnimatedBounceState();
}

class _AnimatedBounceState extends State<AnimatedBounce>
    with SingleTickerProviderStateMixin {
  late AnimationController ctrl;
  @override
  void initState() {
    super.initState();
    ctrl = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (c, child) =>
          Transform.translate(offset: Offset(0, -10 * ctrl.value), child: child),
      child: widget.child,
    );
  }
}

// 🔹 Pulse animation
class AnimatedPulse extends StatefulWidget {
  final Widget child;
  final int delay;
  const AnimatedPulse({super.key, required this.child, required this.delay});
  @override
  State<AnimatedPulse> createState() => _AnimatedPulseState();
}

class _AnimatedPulseState extends State<AnimatedPulse>
    with SingleTickerProviderStateMixin {
  late AnimationController ctrl;
  @override
  void initState() {
    super.initState();
    ctrl = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (c, child) =>
          Transform.scale(scale: 1 + 0.1 * ctrl.value, child: child),
      child: widget.child,
    );
  }
}
