//  ONE-PAGE PORTFOLIO WITH EVERYTHING

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:wp_world/widgets/layout/floating_header.dart';
import 'package:wp_world/widgets/layout/footer.dart';

import 'package:wp_world/sections/about_section.dart';
import 'package:wp_world/sections/contact_section.dart';
import 'package:wp_world/sections/projects_section.dart';
import 'package:wp_world/sections/hero_section.dart';

@RoutePage()
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  Future<void> _scrollToSection(GlobalKey key) async {
    final context = key.currentContext;

    if (context == null) return;

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _heroKey),

                ProjectsSection(key: _projectsKey),

                AboutSection(key: _aboutKey, skillsKey: _skillsKey),

                ContactSection(key: _contactKey),

                const Footer(),
              ],
            ),
          ),

          FloatingHeader(
            onHomeTap: () => _scrollToSection(_heroKey),
            onProjectsTap: () => _scrollToSection(_projectsKey),
            onAboutTap: () => _scrollToSection(_aboutKey),
            onSkillsTap: () => _scrollToSection(_skillsKey),
            onContactTap: () => _scrollToSection(_contactKey),
          ),
        ],
      ),
    );
  }
}
