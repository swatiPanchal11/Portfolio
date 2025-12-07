import 'dart:ui'; // REQUIRED for ImageFilter.blur
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:responsive_framework/responsive_framework.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not open $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveBreakpoints.of(context).isMobile;

    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,

      // ⭐ Glassmorphism
      flexibleSpace: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0F0F1A).withOpacity(0.65),
                  const Color(0xFF1B1B2E).withOpacity(0.55),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
      ),

      title: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 10 : 20,
          vertical: isMobile ? 0 : 4,
        ),
        child: Row(
          mainAxisAlignment:
              isMobile ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
          children: [
            // ⭐ Neon Gradient Name
            ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [
                    Color(0xFF7A5CFF),
                    Color(0xFF00E5FF),
                  ],
                ).createShader(bounds);
              },
              child: Text(
                "Swati Panchal",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.blueAccent.withOpacity(0.6),
                          blurRadius: 12,
                        )
                      ],
                    ),
              ),
            ),

            // ⭐ Desktop Icons
            if (!isMobile)
              Row(
                children: [
                  _navIcon(
                    icon: Icons.phone_rounded,
                    tooltip: "Call",
                    glowColor: Colors.cyanAccent,
                    onTap: () => _launchUrl('tel:+916359737700'),
                  ),
                  const SizedBox(width: 18),

                  _navIcon(
                    icon: Icons.link_rounded,
                    tooltip: "LinkedIn",
                    glowColor: Colors.blueAccent,
                    onTap: () => _launchUrl(
                        'https://www.linkedin.com/in/swati-panchal-8bb0a9321/'),
                  ),
                  const SizedBox(width: 18),

                  _navIcon(
                    icon: Icons.code_rounded,
                    tooltip: "GitHub",
                    glowColor: Colors.purpleAccent,
                    onTap: () => _launchUrl('https://github.com/swatiPanchal11'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // ⭐ Glowing Circular Icon
  Widget _navIcon({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    required Color glowColor,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF1A1A2E).withOpacity(0.45),
            border: Border.all(
              color: glowColor.withOpacity(0.55),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: glowColor.withOpacity(0.55),
                blurRadius: 18,
                spreadRadius: 1,
              )
            ],
          ),
          child: Icon(
            icon,
            size: 22,
            color: glowColor,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
