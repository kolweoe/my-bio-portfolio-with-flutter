import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';

const Color ink = Color(0xFF17243A);
const Color cream = Color(0xFFF7F4ED);
const Color orange = Color(0xFFE58B48);
const Color muted = Color(0xFF77736D);
const Color pale = Color(0xFFEFEAE0);
const Color white = Color(0xFFFFFFFF);

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.number,
    required this.kicker,
    required this.title,
    this.subtitle,
  });

  final String number;
  final String kicker;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$number / $kicker'.toUpperCase(),
          style: const TextStyle(
            color: orange,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            color: ink,
            fontSize: 27,
            height: 1.08,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: const TextStyle(color: muted, fontSize: 13, height: 1.5),
          ),
        ],
      ],
    );
  }
}

class PortfolioButton extends StatefulWidget {
  const PortfolioButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.outlined = false,
    this.icon = Icons.arrow_outward_rounded,
  });

  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  final IconData icon;

  @override
  State<PortfolioButton> createState() => _PortfolioButtonState();
}

class _PortfolioButtonState extends State<PortfolioButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final background = widget.outlined
        ? (_hovered ? pale : Colors.transparent)
        : (_hovered ? const Color(0xFF263B5B) : ink);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed ? 0.97 : (_hovered ? 1.015 : 1),
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: widget.outlined ? const Color(0xFFD8D0C3) : ink,
              ),
              boxShadow: !widget.outlined && _hovered
                  ? [
                      BoxShadow(
                        color: ink.withOpacity(0.14),
                        blurRadius: 13,
                        offset: const Offset(0, 5),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: TextStyle(
                    color: white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedSlide(
                  offset: _hovered ? const Offset(0.15, -0.08) : Offset.zero,
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    widget.icon,
                    size: 15,
                    color: widget.outlined ? white : orange,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.profileImage,
    required this.onExplore,
  });

  final String profileImage;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width > 620;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isWide ? 30 : 17),
      decoration: BoxDecoration(
        color: ink,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _heroText(isWide)),
              SizedBox(width: isWide ? 14 : 5),
              _profileVisual(
                profileImage,
                isWide ? 190 : 155,
                isWide ? 210 : 180,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroText(bool isWide) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'STUDENT · BEGINNER SOFTWARE ENGINEER',
          style: TextStyle(
            color: orange,
            fontSize: isWide ? 9 : 7,
            fontWeight: FontWeight.w800,
            letterSpacing: isWide ? 1.1 : 0.3,
          ),
        ),
        SizedBox(height: isWide ? 14 : 9),
        Text(
          'Langkah kecil,\nmimpi besar.',
          style: TextStyle(
            color: white,
            fontSize: isWide ? 31 : 23,
            height: 1.05,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
          ),
        ),
        SizedBox(height: isWide ? 12 : 8),
        Text(
          'Muhammad Yusuf Andriyanto',
          style: TextStyle(
            color: white,
            fontSize: isWide ? 13 : 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: isWide ? 7 : 5),
        Text(
          'Belajar, bereksperimen, dan membangun sesuatu satu langkah demi satu langkah.',
          style: TextStyle(
            color: const Color(0xFFD2D7DF),
            fontSize: isWide ? 12 : 9,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 12),

        SizedBox(
          width: 190,
          child: PortfolioButton(
            label: 'Explore My Projects',
            onPressed: onExplore,
            icon: Icons.arrow_forward_rounded,
          ),
        ),
      ],
    );
  }

  Widget _profileVisual(String path, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(color: Colors.transparent),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        path,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(Icons.person_outline, color: Color(0xFFE8E1D5), size: 58),
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '01',
          kicker: 'The Person',
          title: 'A Little About Me',
          subtitle: 'A little introduction to the person behind the projects.',
        ),
        const SizedBox(height: 16),
        ...PortfolioData.bio.map(
          (paragraph) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              paragraph,
              style: const TextStyle(color: ink, fontSize: 13, height: 1.65),
            ),
          ),
        ),
        const SizedBox(height: 7),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFEAE4D9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _InfoLine(label: 'FULL NAME', value: PortfolioData.name),
              _InfoLine(
                label: 'PREFERRED NAME',
                value: PortfolioData.shortName,
              ),
              _InfoLine(label: 'EDUCATION', value: PortfolioData.major),
              _InfoLine(label: 'INSTITUTION', value: PortfolioData.university),
              _InfoLine(label: 'CURRENT STATUS', value: PortfolioData.semester),
              _InfoLine(label: 'ENROLLMENT', value: PortfolioData.enrollment),
              _InfoLine(
                label: 'ORGANIZATION',
                value: PortfolioData.organization,
              ),
              _InfoLine(label: 'LOCATION', value: PortfolioData.location),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: orange,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: ink,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '02',
          kicker: 'The Toolkit',
          title: 'Learning by doing.',
          subtitle: 'Developing skills one small step at a time.',
        ),
        const SizedBox(height: 15),
        ...PortfolioData.skills.map(
          (skill) => Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 45,
                  child: Text(
                    skill.$2,
                    style: const TextStyle(
                      color: orange,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        skill.$1,
                        style: const TextStyle(
                          color: ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        skill.$3,
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'INTERESTS',
          style: TextStyle(
            color: orange,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 9),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFECE2D4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ALSO INTERESTED IN',
                style: TextStyle(
                  color: orange,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Flutter Development · Foreign Languages · Improving Programming Fundamentals',
                style: TextStyle(
                  color: ink,
                  fontSize: 11,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key, required this.projectImage});
  final String projectImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '03',
          kicker: 'Selected Work',
          title: 'Small pixels.\nPractical ideas.',
          subtitle:
              'A personal project built through curiosity and experimentation.',
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFDCD6CB),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                projectImage,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF26334A),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.grid_view_rounded, color: orange, size: 40),
                        SizedBox(height: 8),
                        Text(
                          'PIXEL FORGE PREVIEW',
                          style: TextStyle(
                            color: white,
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'PIXEL FORGE',
          style: TextStyle(
            color: ink,
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Personal Desktop Application',
          style: TextStyle(color: muted, fontSize: 11),
        ),
        const SizedBox(height: 11),
        const Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            _Tag('Python'),
            _Tag('PySide6'),
            _Tag('Desktop App'),
            _Tag('Solo Project'),
          ],
        ),
        const SizedBox(height: 13),
        const Text(
          'PixelForge is a lightweight desktop application designed for pixel artists to reference images, sample colors, and organize color palettes in one convenient workspace.',
          style: TextStyle(color: ink, fontSize: 12, height: 1.6),
        ),
        const SizedBox(height: 8),
        const Text(
          'Built with Python and PySide6, PixelForge focuses on a simple interface, responsive image navigation, and low memory usage.',
          style: TextStyle(color: ink, fontSize: 12, height: 1.6),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: ink,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: [
              Icon(Icons.code_rounded, color: orange, size: 19),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Independently developed as a personal project.',
                  style: TextStyle(color: white, fontSize: 11, height: 1.45),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: pale,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: ink,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class JourneySection extends StatelessWidget {
  const JourneySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '04',
          kicker: 'My Journey',
          title: 'My Journey',
          subtitle: 'Not about moving fast. About continuing to grow.',
        ),
        const SizedBox(height: 18),
        ...PortfolioData.journey.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 17),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 11,
                      height: 11,
                      decoration: const BoxDecoration(
                        color: orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                    if (index != PortfolioData.journey.length - 1)
                      Container(
                        width: 1,
                        height: 67,
                        color: const Color(0xFFD8D0C3),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1.toUpperCase(),
                        style: const TextStyle(
                          color: orange,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.$2,
                        style: const TextStyle(
                          color: ink,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.$3,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class InterestsSection extends StatelessWidget {
  const InterestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        '01 / TECHNOLOGY',
        'Beyond the code',
        'Enjoys coding, exploring software, and experimenting with new ideas.',
      ),
      (
        '02 / DONGHUA',
        'Stories & imagination',
        'Enjoys watching donghua and exploring its creative worlds and visual styles.',
      ),
      (
        '03 / SPORTS',
        'Stay active',
        'Enjoys sports as part of personal interests and everyday life.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '05',
          kicker: 'A Few Things I Like',
          title: 'Beyond the Code',
        ),
        const SizedBox(height: 14),
        ...items.map(
          (item) => Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.$1,
                  style: const TextStyle(
                    color: orange,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.$2,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.$3,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                    height: 1.5,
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

class GoalsSection extends StatelessWidget {
  const GoalsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          number: '06',
          kicker: 'Looking Ahead',
          title: "Where I'm Heading",
          subtitle: 'The future I want to work toward, one step at a time.',
        ),
        const SizedBox(height: 15),
        ...PortfolioData.goals.map(
          (goal) => Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: pale,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Text(
                      goal.$3,
                      style: const TextStyle(
                        color: orange,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.$1,
                        style: const TextStyle(
                          color: ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        goal.$2,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 10.5,
                          height: 1.5,
                        ),
                      ),
                    ],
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

class MottoSection extends StatelessWidget {
  const MottoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 27),
      decoration: BoxDecoration(
        color: const Color(0xFFEAD8C5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'A PERSONAL REMINDER',
            style: TextStyle(
              color: orange,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
            ),
          ),
          SizedBox(height: 10),
          Text(
            '“Menjalani hidup dengan tenang dan bahagia.”',
            style: TextStyle(
              color: ink,
              fontSize: 23,
              height: 1.15,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'A simple thought that keeps me grounded.',
            style: TextStyle(color: muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ink,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LET’S CONNECT',
            style: TextStyle(
              color: orange,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Good things start\nwith a conversation.',
            style: TextStyle(
              color: white,
              fontSize: 25,
              height: 1.1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Find me on these platforms. I’m always happy to connect.',
            style: TextStyle(
              color: Color(0xFFD2D7DF),
              fontSize: 11,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 17),
          _SocialButton(
            label: 'GitHub  ·  github.com/kolweoe',
            icon: Icons.code_rounded,
            onTap: () =>
                _showLinkInfo(context, 'GitHub', 'https://github.com/kolweoe'),
          ),
          const SizedBox(height: 8),
          _SocialButton(
            label: 'Instagram  ·  @m_ysf_a',
            icon: Icons.camera_alt_outlined,
            onTap: () => _showLinkInfo(
              context,
              'Instagram',
              'https://instagram.com/m_ysf_a',
            ),
          ),
        ],
      ),
    );
  }

  void _showLinkInfo(BuildContext context, String service, String url) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(service),
        content: SelectableText(url),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF26364F),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: orange, size: 17),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.arrow_outward_rounded, color: white, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class AppreciationSection extends StatelessWidget {
  const AppreciationSection({
    super.key,
    required this.count,
    required this.onAppreciate,
  });

  final int count;
  final VoidCallback onAppreciate;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: ink,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'A SMALL NOTE',
                style: TextStyle(
                  color: orange,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const Icon(
                Icons.favorite_rounded,
                color: Color(0xFFE58B78),
                size: 23,
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Text(
            'Every step matters.',
            style: TextStyle(
              color: white,
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Thank you for taking the time to explore my journey.',
            style: TextStyle(
              color: Color(0xFFD2D7DF),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 17),
          const Divider(color: Color(0xFF46536A)),
          const SizedBox(height: 12),
          const Text(
            '“Small steps every day,',
            style: TextStyle(
              color: white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.6,
            ),
          ),
          const Text(
            'will lead to something meaningful.”',
            style: TextStyle(
              color: white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Enjoying my portfolio?',
                  style: TextStyle(color: Color(0xFFD2D7DF), fontSize: 11),
                ),
              ),
              FilledButton.icon(
                onPressed: onAppreciate,
                icon: const Icon(Icons.thumb_up_alt_outlined, size: 15),
                label: Text('Appreciate ($count)'),
                style: FilledButton.styleFrom(
                  backgroundColor: white,
                  foregroundColor: ink,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
