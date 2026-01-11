import 'dart:math' as math;
import 'package:api_test/feature/auth/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});


  @override
  Widget build(BuildContext context) {
    //final mq = MediaQuery.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
      floatingActionButton: _GradientFab(
        onTap: () {},
      ),
      bottomNavigationBar: _BottomNavBar(
        onChanged: controller.onNavChanged,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned.fill(child: _GridBackground()),
            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final maxW = constraints.maxWidth;
                  final horizontal = math.min(20.0, maxW * 0.06);
                  final contentW = math.min(maxW, 520.0);

                  return Align(
                    alignment: Alignment.topCenter,
                    child: SizedBox(
                      width: contentW,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          horizontal,
                          14,
                          horizontal,
                          120, // space for FAB + bottom bar
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _Header(
                              onTapNotification: () {},
                            ),
                            const SizedBox(height: 14),
                            const _HeroBanner(),
                            const SizedBox(height: 14),
                            _StatsRow(),
                            const SizedBox(height: 18),
                            Text(
                              'Completed Challenges',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _CompletedList(),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ----------------------------- Header ----------------------------- */

class _Header extends GetView<HomeController> {
  const _Header({required this.onTapNotification});

  final VoidCallback onTapNotification;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mq = MediaQuery.of(context);
    final avatarSize = math.max(44.0, mq.size.width * 0.12);

    return Row(
      children: [
        CircleAvatar(
          radius: avatarSize / 2,
          backgroundColor: const Color(0xFFE9ECF5),
          child: Icon(
            Icons.person,
            size: avatarSize * 0.55,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back !',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black.withOpacity(0.35),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Obx(
                () => Text(
                  controller.userName.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        _CircleIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: onTapNotification,
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const SizedBox(
          width: 52,
          height: 52,
          child: Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF21C2D8),
            size: 26,
          ),
        ),
      ),
    );
  }
}

/* ----------------------------- Hero Banner ----------------------------- */

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFB8DA3A),
            Color(0xFF32D1B0),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            // subtle pattern overlay
            Positioned.fill(
              child: CustomPaint(
                painter: _LeafPatternPainter(
                  color: Colors.white.withOpacity(0.10),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              child: Row(
                children: [
                  Expanded(
                    child: _HeroTextBlock(
                      titleStyle: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const _HeroIllustrationPlaceholder(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroTextBlock extends StatelessWidget {
  const _HeroTextBlock({this.titleStyle});

  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    //final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: titleStyle,
            children: const [
              TextSpan(text: 'Turn Challenges Into\n'),
              TextSpan(
                text: 'Innovative',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextSpan(text: ' Solutions'),
            ],
          ),
        ),
        const Spacer(),
        _PrimaryPillButton(
          text: 'Create Now',
          onTap: () {},
        ),
      ],
    );
  }
}

class _PrimaryPillButton extends StatelessWidget {
  const _PrimaryPillButton({
    required this.text,
    required this.onTap,
  });

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF46DCE9),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF083A3F),
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
      ),
    );
  }
}

class _HeroIllustrationPlaceholder extends StatelessWidget {
  const _HeroIllustrationPlaceholder();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.05,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD54A).withOpacity(0.95),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Icon(
                  Icons.emoji_emotions_outlined,
                  size: 60,
                  color: Color(0xFF1F2937),
                ),
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: Transform.rotate(
              angle: -0.18,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3D6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Color(0xFF22C55E),
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ----------------------------- Stats ----------------------------- */

class _StatsRow extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Obx(
            () => _StatCard(
              title: 'Total Challenges',
              value: controller.totalChallenges.value.toString(),
              icon: Icons.star_rounded,
              iconBg: const Color(0xFFFFF3D6),
              iconColor: const Color(0xFFF59E0B),
              titleStyle: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black.withOpacity(0.55),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Obx(
            () => _StatCard(
              title: 'Active Challenges',
              value: controller.activeChallenges.value.toString(),
              icon: Icons.groups_rounded,
              iconBg: const Color(0xFFE9FBFF),
              iconColor: const Color(0xFF06B6D4),
              titleStyle: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black.withOpacity(0.55),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    this.titleStyle,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 92,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: titleStyle),
                const Spacer(),
                Text(
                  value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
        ],
      ),
    );
  }
}

/* ----------------------------- Completed List ----------------------------- */

class _CompletedList extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.completedChallenges.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final item = controller.completedChallenges[index];
          return _ChallengeCard(item: item);
        },
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({required this.item});

  final ChallengeItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFE9ECF5),
                child: Icon(Icons.person, color: Color(0xFF6B7280)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.userName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.role,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.black.withOpacity(0.45),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.isAwarded) _StatusBadge(text: item.statusText),
              const SizedBox(width: 6),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert_rounded),
                splashRadius: 22,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          _DescriptionWithSeeMore(text: item.description),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _TagsRow(tags: item.tags)),
              const SizedBox(width: 10),
              _PointsPill(text: item.pointsLabel),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: Colors.black.withOpacity(0.08), height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              _MetaIcon(
                icon: Icons.favorite_rounded,
                color: const Color(0xFFEF4444),
                count: item.likes,
              ),
              const SizedBox(width: 18),
              _MetaIcon(
                icon: Icons.mode_comment_outlined,
                color: Colors.black.withOpacity(0.55),
                count: item.comments,
              ),
              const SizedBox(width: 18),
              Icon(
                Icons.ios_share_rounded,
                color: Colors.black.withOpacity(0.55),
              ),
              const Spacer(),
              if (item.isAwarded)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6E7EB),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Seed Point Awarded',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: Colors.black.withOpacity(0.6),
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

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD54A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.spa_rounded, size: 16, color: Color(0xFF1F2937)),
          const SizedBox(width: 6),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF1F2937),
                ),
          ),
        ],
      ),
    );
  }
}

class _DescriptionWithSeeMore extends StatelessWidget {
  const _DescriptionWithSeeMore({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodyLarge?.copyWith(
          height: 1.3,
          color: Colors.black.withOpacity(0.68),
          fontWeight: FontWeight.w600,
        );

    return RichText(
      text: TextSpan(
        style: base,
        children: [
          TextSpan(text: text),
          const TextSpan(text: ' '),
          TextSpan(
            text: 'See More',
            style: base?.copyWith(
              color: const Color(0xFF22C2D8),
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _TagsRow extends StatelessWidget {
  const _TagsRow({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Colors.black.withOpacity(0.55),
          fontWeight: FontWeight.w800,
        );

    return Wrap(
      spacing: 14,
      runSpacing: 8,
      children: tags
          .map(
            (t) => Text(
              t,
              style: style,
            ),
          )
          .toList(),
    );
  }
}

class _PointsPill extends StatelessWidget {
  const _PointsPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w900,
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.eco_rounded, size: 18, color: Color(0xFF16A34A)),
        const SizedBox(width: 6),
        Text(text, style: style),
      ],
    );
  }
}

class _MetaIcon extends StatelessWidget {
  const _MetaIcon({
    required this.icon,
    required this.color,
    required this.count,
  });

  final IconData icon;
  final Color color;
  final int count;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: Colors.black.withOpacity(0.6),
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(width: 6),
        Text(count.toString(), style: style),
      ],
    );
  }
}

/* ----------------------------- FAB ----------------------------- */

class _GradientFab extends StatelessWidget {
  const _GradientFab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: const CircleBorder(),
      elevation: 10,
      color: Colors.transparent,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Ink(
          width: 62,
          height: 62,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF46DCE9),
                Color(0xFFFFD54A),
              ],
            ),
          ),
          child: const Icon(Icons.add, size: 30, color: Color(0xFF0B0F1A)),
        ),
      ),
    );
  }
}

/* ----------------------------- Bottom Nav ----------------------------- */

class _BottomNavBar extends GetView<HomeController> {
  const _BottomNavBar({required this.onChanged});

  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => NavigationBar(
        height: 70,
        selectedIndex: controller.selectedNavIndex.value,
        onDestinationSelected: onChanged,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFF46DCE9).withOpacity(0.35),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_rounded),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(Icons.chat_bubble_rounded),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: '',
          ),
        ],
      ),
    );
  }
}

/* ----------------------------- Background + Painters ----------------------------- */

class _GridBackground extends StatelessWidget {
  const _GridBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GridPainter(
        lineColor: Colors.black.withOpacity(0.04),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final Color lineColor;

  _GridPainter({required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 1;

    const step = 56.0;

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor;
}

class _LeafPatternPainter extends CustomPainter {
  final Color color;

  _LeafPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const gap = 30.0;
    final path = Path();

    for (double y = -gap; y < size.height + gap; y += gap) {
      for (double x = -gap; x < size.width + gap; x += gap) {
        final cx = x + gap * 0.5;
        final cy = y + gap * 0.5;

        // tiny "leaf" shape
        path.reset();
        path.moveTo(cx, cy - 5);
        path.quadraticBezierTo(cx + 6, cy - 2, cx, cy + 6);
        path.quadraticBezierTo(cx - 6, cy - 2, cx, cy - 5);

        canvas.drawPath(path, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LeafPatternPainter oldDelegate) =>
      oldDelegate.color != color;
}
