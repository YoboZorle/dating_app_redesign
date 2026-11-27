import 'package:flutter/material.dart';
import 'package:flutter_3d_carousel/flutter_3d_carousel.dart';

void main() => runApp(const SafeSpaceApp());

class SafeSpaceApp extends StatelessWidget {
  const SafeSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeSpace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF6D37E),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
      ),
      home: const SafeSpaceHomeScreen(),
    );
  }
}

class ProfileIntro {
  const ProfileIntro({
    required this.name,
    required this.age,
    required this.verified,
    required this.matchPercent,
    required this.intentLabel,
    required this.introTag,
    required this.badgeText,
    required this.imageUrl,
  });

  final String name;
  final int age;
  final bool verified;
  final int matchPercent;
  final String intentLabel;
  final String introTag;
  final String badgeText;
  final String imageUrl;
}

const kProfileIntros = <ProfileIntro>[
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 01 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=900&q=80',
  ),
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 02 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=900&q=80',
  ),
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 03 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=900&q=80',
  ),
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 04 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=900&q=80',
  ),
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 05 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
  ),
  ProfileIntro(
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    introTag: 'INTRO 06 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=900&q=80',
  ),
];

class SafeSpaceHomeScreen extends StatefulWidget {
  const SafeSpaceHomeScreen({super.key});

  @override
  State<SafeSpaceHomeScreen> createState() => _SafeSpaceHomeScreenState();
}

class _SafeSpaceHomeScreenState extends State<SafeSpaceHomeScreen> {
  // Starts at index 2 ("INTRO 03 / 06") to match the screenshot.
  int _selectedIndex = 2;
  int _carouselBaseIndex = 2;
  int _carouselKey = 0;
  bool _bookmarked = false;
  int _bottomTabIndex = 1; // 0: Grid/Explore, 1: Marriage, 2: Messages

  int _wrapIndex(int index) {
    final len = kProfileIntros.length;
    return (index % len + len) % len;
  }

  void _selectProfile(int index) {
    if (!mounted || kProfileIntros.isEmpty) return;
    final nextIndex = _wrapIndex(index);
    setState(() {
      _selectedIndex = nextIndex;
      _carouselBaseIndex = nextIndex;
      _carouselKey++;
    });
  }

  void _onCarouselValueChanged(double value) {
    if (!mounted || kProfileIntros.isEmpty || !value.isFinite) return;
    const twoPi = 6.283185307179586;
    final stepAngle = twoPi / kProfileIntros.length;
    final rotationSteps = -(value / stepAngle).round();
    final nextIndex = _wrapIndex(_carouselBaseIndex + rotationSteps);
    if (nextIndex == _selectedIndex) return;
    setState(() {
      _selectedIndex = nextIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final profile = kProfileIntros[_selectedIndex];
    final cardWidth = (size.width * 0.86).clamp(300.0, 420.0);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _TopBrandBar(),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                width: cardWidth,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF21130F),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                      child: _ProfileHeaderBlock(profile: profile),
                    ),
                    Expanded(
                      child: SizedBox(
                        width: size.width,
                        child: CarouselWidget3D(
                          key: ValueKey<int>(_carouselKey),
                          radius: size.width * 0.56,
                          childScale: 0.96,
                          onValueChanged: _onCarouselValueChanged,
                          dragEndBehavior: DragEndBehavior.snapToNearest,
                          backgroundTapBehavior:
                              BackgroundTapBehavior.startAndSnapToNearest,
                          childTapBehavior: ChildTapBehavior.stopAndSnapToChild,
                          isDragInteractive: true,
                          onlyRenderForeground: false,
                          clockwise: false,
                          backgroundBlur: 0,
                          spinWhileRotating: false,
                          shouldRotate: false,
                          timeForFullRevolution: 24000,
                          snapTimeInMillis: 260,
                          perspectiveStrength: 0.0012,
                          dragSensitivity: 1.1,
                          children: List.generate(kProfileIntros.length, (
                            position,
                          ) {
                            final imageIndex = _wrapIndex(
                              _carouselBaseIndex + position,
                            );
                            final item = kProfileIntros[imageIndex];

                            return CarouselChild(
                              onTap: () => _selectProfile(imageIndex),
                              child: SizedBox(
                                width: cardWidth,
                                child: _PhotoCard(
                                  item: item,
                                  bookmarked: _bookmarked,
                                  onToggleBookmark: () {
                                    setState(() => _bookmarked = !_bookmarked);
                                  },
                                  onSend: () =>
                                      _selectProfile(_selectedIndex + 1),
                                  onLike: () =>
                                      _selectProfile(_selectedIndex + 1),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _BottomNavigationPill(
              activeIndex: _bottomTabIndex,
              avatarUrl: profile.imageUrl,
              onSelectTab: (idx) => setState(() => _bottomTabIndex = idx),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}

class _TopBrandBar extends StatelessWidget {
  const _TopBrandBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFF171717),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.drag_handle_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'SafeSpace',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w700,
                  fontSize: 25,
                  color: Color(0xFFF3B59B),
                  letterSpacing: -0.4,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 56,
            height: 44,
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 4, top: 6),
                  child: Icon(
                    Icons.shield_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                Positioned(
                  top: 2,
                  left: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE91E63),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      '3/3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeaderBlock extends StatelessWidget {
  const _ProfileHeaderBlock({required this.profile});

  final ProfileIntro profile;

  @override
  Widget build(BuildContext context) {
    final ratio = (profile.matchPercent / 100).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${profile.name}, ${profile.age}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
            if (profile.verified) ...[
              const SizedBox(width: 7),
              Container(
                width: 19,
                height: 19,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Color(0xFF21130F),
                  size: 13,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            SizedBox(
              width: 34,
              height: 6,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: ratio,
                  backgroundColor: Colors.white.withValues(alpha: 0.16),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF42C773),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${profile.matchPercent}% MATCH / ${profile.intentLabel}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFD6C8C2),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({
    required this.item,
    required this.bookmarked,
    required this.onToggleBookmark,
    required this.onSend,
    required this.onLike,
  });

  final ProfileIntro item;
  final bool bookmarked;
  final VoidCallback onToggleBookmark;
  final VoidCallback onSend;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF2C1914),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            item.imageUrl,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFFF6D37E),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => const ColoredBox(
              color: Color(0xFF2E1A15),
              child: Center(
                child: Icon(
                  Icons.portrait_rounded,
                  size: 56,
                  color: Color(0xFF9C847C),
                ),
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x66000000),
                  Colors.transparent,
                  Color(0x88000000),
                ],
                stops: [0.0, 0.42, 1.0],
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.introTag,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    item.badgeText,
                    style: const TextStyle(
                      color: Color(0xFF1A1412),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _GlassCircleAction(
                  icon: bookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  onTap: onToggleBookmark,
                ),
                const SizedBox(width: 10),
                _GlassCircleAction(icon: Icons.near_me_rounded, onTap: onSend),
                const Spacer(),
                GestureDetector(
                  onTap: onLike,
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFF6DE94), Color(0xFFEDAA89)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.28),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.favorite_rounded,
                      color: Color(0xFF141110),
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassCircleAction extends StatelessWidget {
  const _GlassCircleAction({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.24),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

class _BottomNavigationPill extends StatelessWidget {
  const _BottomNavigationPill({
    required this.activeIndex,
    required this.avatarUrl,
    required this.onSelectTab,
  });

  final int activeIndex;
  final String avatarUrl;
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => onSelectTab(0),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: activeIndex == 0
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.25),
                ),
              ),
              child: ClipOval(
                child: Image.network(
                  avatarUrl,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () => onSelectTab(0),
            child: Icon(
              Icons.grid_view_rounded,
              size: 22,
              color: activeIndex == 0
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.28),
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () => onSelectTab(1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: activeIndex == 1
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.local_fire_department_outlined,
                    size: 18,
                    color: activeIndex == 1
                        ? const Color(0xFF111111)
                        : Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Marriage',
                    style: TextStyle(
                      color: activeIndex == 1
                          ? const Color(0xFF111111)
                          : Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () => onSelectTab(2),
            child: Icon(
              Icons.chat_bubble_rounded,
              size: 21,
              color: activeIndex == 2
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.28),
            ),
          ),
        ],
      ),
    );
  }
}
