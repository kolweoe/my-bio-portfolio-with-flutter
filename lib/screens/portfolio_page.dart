import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/portfolio_sections.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _projectKey = GlobalKey();
  final _contactKey = GlobalKey();

  int _appreciationCount = 0;
  bool _isAvailable = true;

  static const _profileImage = 'assets/images/profile.png';
  static const _projectImage = 'assets/images/pixel_forge.png';

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      alignment: 0.04,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 940),
            child: Column(
              children: [
                _topBar(),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(key: _heroKey),
                        HeroSection(
                          profileImage: _profileImage,
                          onExplore: () => _scrollTo(_projectKey),
                        ),
                        const SizedBox(height: 35),
                        Container(key: _aboutKey),
                        const AboutSection(),
                        const SizedBox(height: 35),
                        const SkillsSection(),
                        const SizedBox(height: 35),
                        Container(key: _projectKey),
                        const ProjectSection(projectImage: _projectImage),
                        const SizedBox(height: 35),
                        const JourneySection(),
                        const SizedBox(height: 35),
                        const InterestsSection(),
                        const SizedBox(height: 35),
                        const GoalsSection(),
                        const SizedBox(height: 27),
                        const MottoSection(),
                        const SizedBox(height: 27),
                        Container(key: _contactKey),
                        const ContactSection(),
                        const SizedBox(height: 15),
                        Center(
                          child: AppreciationSection(
                            count: _appreciationCount,
                            onAppreciate: () =>
                                setState(() => _appreciationCount++),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Center(child: _footer()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              "YUSUF'S PERSONAL PORTFOLIO",
              style: TextStyle(
                color: ink,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.1,
              ),
            ),
          ),
          TextButton(
            onPressed: () => _scrollTo(_contactKey),
            style: TextButton.styleFrom(
              foregroundColor: ink,
              visualDensity: VisualDensity.compact,
            ),
            child: const Text(
              '2026',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Column(
      children: [
        const Text(
          'Designed & developed by Yusuf',
          style: TextStyle(
            color: muted,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'A personal learning journey · 2026',
          style: TextStyle(color: muted, fontSize: 9),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => setState(() => _isAvailable = !_isAvailable),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: _isAvailable
                  ? const Color(0xFFE6F0E8)
                  : const Color(0xFFF5E9DC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.circle,
                  size: 7,
                  color: _isAvailable ? const Color(0xFF39845A) : orange,
                ),
                const SizedBox(width: 7),
                Text(
                  _isAvailable
                      ? 'Currently learning & open to connect'
                      : 'Currently focusing',
                  style: const TextStyle(
                    color: ink,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
