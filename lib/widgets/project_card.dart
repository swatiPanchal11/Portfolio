import 'dart:ui';
import 'package:flutter/material.dart'; 
import 'package:url_launcher/url_launcher.dart'; 
import 'package:responsive_framework/responsive_framework.dart';

// ⭐ Project Card Widget
class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String tech;
  final String imagePath;
  final String link;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.tech,
    required this.imagePath,
    required this.link,
  });

  Future<void> _openGitHub(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch GitHub link");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 14),

            // TITLE
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // DESCRIPTION
            Text(
              description,
              style: const TextStyle(
                color: Colors.white70,
                height: 1.4,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 10),

            // TECH STACK
            Text(
              tech,
              style: TextStyle(
                color: Colors.blue.shade200,
                fontSize: 12,
              ),
            ),

            const Spacer(),

            // ⭐ GITHUB BUTTON (Clean & Modern)
            Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: () => _openGitHub(link),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.link, color: Colors.white, size: 16),
                      SizedBox(width: 6),
                      Text(
                        "View on GitHub",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
