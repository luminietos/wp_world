import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  final GlobalKey skillsKey;

  const AboutSection({super.key, required this.skillsKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.green.withOpacity(0.05),
      child: Column(
        children: [
          Container(
            height: 600,
            alignment: Alignment.center,
            child: const Text('About Section'),
          ),

          Container(
            key: skillsKey,
            height: 600,
            alignment: Alignment.center,
            child: const Text('Skills Anchor'),
          ),

          Container(
            height: 600,
            alignment: Alignment.center,
            child: const Text('Journey Timeline Placeholder'),
          ),
        ],
      ),
    );
  }
}
