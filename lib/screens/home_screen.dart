import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'project_screen.dart';
import '../widgets/nav_bar.dart';
import '../widgets/tilt_avatar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ------------------ EMAIL ------------------
  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'swatipanchal1911@gmail.com',
      query: 'subject=Portfolio Inquiry',
    );

    if (!await launchUrl(
      emailUri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint("Could not open email");
    }
  }

  // ------------------ PHONE ------------------
  Future<void> _launchPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: '+916359737700',
    );

    if (!await launchUrl(
      phoneUri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint("Could not launch phone dialer");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveBreakpoints.of(context).isMobile;
    final bool isTablet = ResponsiveBreakpoints.of(context).isTablet;

    double horizontalPadding = isMobile ? 24 : (isTablet ? 60 : 120);
    double verticalSpacing = isMobile ? 20 : (isTablet ? 40 : 60);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const NavBar(),

      body: Stack(
        children: [
          // BACKGROUND GRADIENT
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF000014),
                  Color(0xFF020024),
                  Color(0xFF0B0B35),
                  Colors.black,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // STARFIELD
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return CustomPaint(
                painter: StarPainter(_controller.value),
                child: const SizedBox.expand(),
              );
            },
          ),

          // LEFT PLANET
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Positioned(
                top: 150 + sin(_controller.value * 2 * pi) * 20,
                left: 40,
                child: Opacity(
                  opacity: 0.4,
                  child: Image.asset(
                    "assets/images/planet1.png",
                    width: isMobile ? 90 : 150,
                  ),
                ),
              );
            },
          ),

          // RIGHT PLANET
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Positioned(
                bottom: 120 + cos(_controller.value * 2 * pi) * 20,
                right: 50,
                child: Opacity(
                  opacity: 0.35,
                  child: Image.asset(
                    "assets/images/planet2.png",
                    width: isMobile ? 80 : 140,
                  ),
                ),
              );
            },
          ),

          // MAIN CONTENT
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalSpacing,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),

                    // 3D Avatar
                    TiltAvatar(
                      size: isMobile ? 65 : 90,
                      image: "assets/images/profile.jpg",
                    ),

                    SizedBox(height: verticalSpacing),

                    // NAME
                    Text(
                      "Hi, I'm Swati Panchal 👋",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    // TITLE
                    Text(
                      "Mobile App Developer | Flutter | Android | Firebase",
                      style: TextStyle(
                        color: Colors.blue.shade200,
                        fontSize: isMobile ? 15 : 18,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: verticalSpacing),

                    // BIO
                    Text(
                      "I build beautiful, high-performance mobile apps with Flutter, Firebase, and modern Android. "
                      "Clean UI, scalable architecture, and smooth user experiences are my core focus.",
                      style: TextStyle(
                        height: 1.6,
                        color: Colors.white70,
                        fontSize: isMobile ? 14 : 16,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: verticalSpacing),

                    // CONTACT ROW
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: _launchPhone,
                          child: Row(
                            children: [
                              Icon(Icons.phone,
                                  color:
                                      Colors.blue.withValues(alpha: 0.85)),
                              const SizedBox(width: 6),
                              const Text(
                                '+91 6359737700',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 25),

                        GestureDetector(
                          onTap: _launchEmail,
                          child: Row(
                            children: [
                              Icon(Icons.email,
                                  color:
                                      Colors.blue.withValues(alpha: 0.85)),
                              const SizedBox(width: 6),
                              const Text(
                                'swatipanchal1911@gmail.com',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: verticalSpacing * 1.2),

                    // PROJECTS BUTTON
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProjectsScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.work_outline),
                      label: const Text("View My Projects"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple.shade400,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 22 : 32,
                          vertical: isMobile ? 12 : 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),

                    SizedBox(height: verticalSpacing * 1.5),

                    Text(
                      "“Code is like art — every app I build tells a story.”",
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: Colors.blue.shade300,
                        fontSize: isMobile ? 14 : 16,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 60),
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

// ------------------ STAR PAINTER ------------------
class StarPainter extends CustomPainter {
  final double animationValue;
  StarPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random();
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.7);

    for (int i = 0; i < 150; i++) {
      final dx = random.nextDouble() * size.width;
      final dy =
          (random.nextDouble() * size.height + animationValue * 20) %
              size.height;
      final radius = random.nextDouble() * 1.8;
      canvas.drawCircle(Offset(dx, dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant StarPainter oldDelegate) => true;
}
