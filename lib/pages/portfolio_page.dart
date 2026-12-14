// ONE-PAGE PORTFOLIO WITH EVERYTHING

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wp_world/l10n/app_localizations.dart';

import 'package:wp_world/models/navigation/portfolio_section.dart';
import 'package:wp_world/widgets/layout/editorial_divider.dart';

import 'package:wp_world/widgets/layout/floating_header.dart';
import 'package:wp_world/widgets/layout/footer.dart';

import 'package:wp_world/sections/about_section.dart';
import 'package:wp_world/sections/contact_section.dart';
import 'package:wp_world/sections/projects_section.dart';
import 'package:wp_world/sections/hero_section.dart';
import 'package:wp_world/utils/url_launcher_helper.dart';

@RoutePage()
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  static const double _headerHeight = 80;
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  PortfolioSection _activeSection = PortfolioSection.home;
  bool _headerVisible = true;
  double _lastOffset = 0;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_handleScroll);
  }

  Future<void> _scrollToSection(GlobalKey key) async {
    final context = key.currentContext;

    if (context == null) return;

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _handleScroll() {
    final currentOffset = _scrollController.offset;

    if (currentOffset <= 0) {
      if (!_headerVisible) {
        setState(() {
          _headerVisible = true;
        });
      }

      _lastOffset = currentOffset;
    } else if (currentOffset > _lastOffset) {
      if (_headerVisible) {
        setState(() {
          _headerVisible = false;
        });
      }
    } else {
      if (!_headerVisible) {
        setState(() {
          _headerVisible = true;
        });
      }
    }

    _lastOffset = currentOffset;

    _updateActiveSection();
  }

  void _updateActiveSection() {
    final sections = [
      (PortfolioSection.home, _heroKey),
      (PortfolioSection.projects, _projectsKey),
      (PortfolioSection.about, _aboutKey),
      (PortfolioSection.skills, _skillsKey),
      (PortfolioSection.contact, _contactKey),
    ];

    double closestDistance = double.infinity;

    PortfolioSection closestSection = PortfolioSection.home;

    for (final section in sections) {
      final context = section.$2.currentContext;
      if (context == null) {
        continue;
      }

      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox == null) {
        continue;
      }

      final position = renderBox.localToGlobal(Offset.zero);

      final distance = position.dy.abs();
      if (distance < closestDistance) {
        closestDistance = distance;
        closestSection = section.$1;
      }
    }

    if (closestSection != _activeSection) {
      setState(() {
        _activeSection = closestSection;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);

    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: const EdgeInsets.only(top: _headerHeight),
              child: Column(
                children: [
                  HeroSection(
                    key: _heroKey,
                    onViewWorkPressed: () => _scrollToSection(_projectsKey),
                    onLetsChatPressed: () => _scrollToSection(_contactKey),
                  ),

                  EditorialDivider(title: localizations.editorialDivWhatNdHow),

                  ProjectsSection(key: _projectsKey),

                  EditorialDivider(title: localizations.editorialDivSkills),

                  AboutSection(key: _aboutKey, skillsKey: _skillsKey),

                  EditorialDivider(title: localizations.editorialDivStatus),

                  ContactSection(key: _contactKey),

                  Footer(
                    onEmailTap: () => _scrollToSection(_contactKey),
                    onProjectsTap: () => _scrollToSection(_projectsKey),
                    onLinkedInTap: () {
                      UrlLauncherHelper.openExternalUrl(
                        context: context,
                        url: 'https://linkedin.com/in/wilmapaloheimo',
                        label: localizations.contactLinkedIn,
                      );
                    },

                    onGitHubTap: () {
                      UrlLauncherHelper.openExternalUrl(
                        context: context,
                        url: 'https://github.com/luminietos',
                        label: localizations.skillsToolsGitHub,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          FloatingHeader(
            activeSection: _activeSection,
            visible: _headerVisible,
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
