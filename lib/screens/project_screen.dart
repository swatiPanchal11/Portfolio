import 'dart:math';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/project_card.dart'; // your new ProjectCard file

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveBreakpoints.of(context).isMobile;
    final bool isTablet = ResponsiveBreakpoints.of(context).isTablet;

    int crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
    double gridSpacing = isMobile ? 18 : 28;
    double padding = isMobile ? 20 : 60;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "My Projects 🚀",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
        ),
      ),

      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF000015),
                  Color(0xFF020024),
                  Color(0xFF080836),
                  Color(0xFF000000),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Stars
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return CustomPaint(
                painter: StarPainter(_controller.value),
                child: const SizedBox.expand(),
              );
            },
          ),

          // Floating planets
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Stack(
                children: [
                  Positioned(
                    top: 140 + sin(_controller.value * 2 * pi) * 18,
                    left: 30,
                    child: Opacity(
                      opacity: 0.35,
                      child: Image.asset(
                        "assets/images/planet1.png",
                        width: isMobile ? 80 : 130,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 130 + cos(_controller.value * 2 * pi) * 18,
                    right: 40,
                    child: Opacity(
                      opacity: 0.32,
                      child: Image.asset(
                        "assets/images/planet2.png",
                        width: isMobile ? 75 : 120,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // MAIN CONTENT
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  padding,
                  isMobile ? 40 : 80,
                  padding,
                  isMobile ? 40 : 60,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Crafted with precision, creativity, and scalable architecture.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.4,
                          ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      "Here are some of my most impactful mobile + Flutter projects.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        height: 1.6,
                        color: Colors.white70,
                        fontSize: isMobile ? 14 : 15,
                      ),
                    ),

                    const SizedBox(height: 40),

                    GridView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: gridSpacing,
                        mainAxisSpacing: gridSpacing,
                        childAspectRatio: isMobile ? 1.05 : 1.15,
                      ),
                      children: const [
                        ProjectCard(
                          title: "MoodMuse – Mental Wellness App",
                          description:
                              "Mood tracking, AI chatbot, biometric login, YouTube API, Firestore backend.",
                          tech:
                              "Flutter | Firestore | Dialogflow | YouTube API | Biometrics",
                          imagePath: "assets/images/moodmuse.jpg",
                          link: "https://github.com/swatiPanchal11/moodmuse",
                        ),

                        ProjectCard(
                          title: "SyncZone – Community App",
                          description:
                              "Real-time chat + voice rooms using Firebase and Agora.",
                          tech:
                              "Android (Java) | Firebase RTDB | Agora Voice",
                          imagePath: "assets/images/synczone.png",
                          link: "https://github.com/swatiPanchal11/Synczone",
                        ),

                        ProjectCard(
                          title: "AI Language Translator",
                          description:
                              "Instant ML-powered translation with synced history.",
                          tech:
                              "Android (Java) | Firebase ML Kit | Realtime DB",
                          imagePath: "assets/images/langTran.jpg",
                          link:
                              "https://github.com/swatiPanchal11/LanguageTranslation",
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),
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

// ⭐ Starfield Painter
class StarPainter extends CustomPainter {
  final double animationValue;

  StarPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random();
    final paint = Paint()..color = Colors.white.withOpacity(0.75);

    for (int i = 0; i < 140; i++) {
      final dx = random.nextDouble() * size.width;
      final dy =
          (random.nextDouble() * size.height + animationValue * 20) % size.height;
      final radius = random.nextDouble() * 1.6;
      canvas.drawCircle(Offset(dx, dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant StarPainter oldDelegate) => true;
}
