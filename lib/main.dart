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

class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.verified,
    required this.matchPercent,
    required this.intentLabel,
    required this.flagEmoji,
    required this.locationLabel,
    required this.genotype,
    required this.introTag,
    required this.badgeText,
    required this.imageUrl,
    required this.fallbackBackdropColor,
  });

  final String id;
  final String name;
  final int age;
  final bool verified;
  final int matchPercent;
  final String intentLabel;
  final String flagEmoji;
  final String locationLabel;
  final String genotype;
  final String introTag;
  final String badgeText;
  final String imageUrl;
  final Color fallbackBackdropColor;
}

const kUserProfiles = <UserProfile>[
  UserProfile(
    id: 'amara',
    name: 'Amara',
    age: 27,
    verified: true,
    matchPercent: 92,
    intentLabel: 'MARRY WITHIN 1 YEAR',
    flagEmoji: '🇳🇬',
    locationLabel: 'Lagos • Nigeria',
    genotype: 'AA Genotype',
    introTag: 'INTRO 01 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
    'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF1F1924),
  ),
  UserProfile(
    id: 'zainab',
    name: 'Zainab',
    age: 26,
    verified: true,
    matchPercent: 84,
    intentLabel: 'MARRY IN 1–2 YEARS',
    flagEmoji: '🇬🇭',
    locationLabel: 'Accra • Ghana',
    genotype: 'AS Genotype',
    introTag: 'INTRO 02 / 06',
    badgeText: 'Super liked you ✨',
    imageUrl:
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF241A15),
  ),
  UserProfile(
    id: 'semanta',
    name: 'Semanta',
    age: 29,
    verified: true,
    matchPercent: 87,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    flagEmoji: '🇿🇦',
    locationLabel: 'Cape Town • South Africa',
    genotype: 'AA Genotype',
    introTag: 'INTRO 03 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
    'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF24130F),
  ),
  UserProfile(
    id: 'chisom',
    name: 'Chisom',
    age: 28,
    verified: true,
    matchPercent: 95,
    intentLabel: 'MARRY WITHIN 1 YEAR',
    flagEmoji: '🇳🇬',
    locationLabel: 'Abuja • Nigeria',
    genotype: 'AA Genotype',
    introTag: 'INTRO 04 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF211822),
  ),
  UserProfile(
    id: 'nadia',
    name: 'Nadia',
    age: 30,
    verified: true,
    matchPercent: 89,
    intentLabel: 'MARRY WITHIN 2 YEARS',
    flagEmoji: '🇰🇪',
    locationLabel: 'Nairobi • Kenya',
    genotype: 'AA Genotype',
    introTag: 'INTRO 05 / 06',
    badgeText: 'New match 💫',
    imageUrl:
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF172022),
  ),
  UserProfile(
    id: 'tolu',
    name: 'Tolu',
    age: 25,
    verified: true,
    matchPercent: 81,
    intentLabel: 'MARRY IN 2–3 YEARS',
    flagEmoji: '🇬🇧',
    locationLabel: 'London • United Kingdom',
    genotype: 'AA Genotype',
    introTag: 'INTRO 06 / 06',
    badgeText: 'Likes you 😍',
    imageUrl:
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=900&q=80',
    fallbackBackdropColor: Color(0xFF23181A),
  ),
];

class SafeSpaceHomeScreen extends StatefulWidget {
  const SafeSpaceHomeScreen({super.key});

  @override
  State<SafeSpaceHomeScreen> createState() => _SafeSpaceHomeScreenState();
}

class _SafeSpaceHomeScreenState extends State<SafeSpaceHomeScreen> {
  int _selectedIndex = 2;
  int _carouselBaseIndex = 2;
  int _carouselEpoch = 0;
  int _bottomTabIndex = 1;
  bool _precached = false;

  final Set<String> _bookmarkedIds = <String>{};
  final Map<String, Color> _extractedBackdropColors = <String, Color>{};

  @override
  void initState() {
    super.initState();
    _extractAllImageBackdrops();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    for (final user in kUserProfiles) {
      precacheImage(NetworkImage(user.imageUrl), context);
    }
  }

  Future<void> _extractAllImageBackdrops() async {
    for (final user in kUserProfiles) {
      if (_extractedBackdropColors.containsKey(user.id)) continue;
      try {
        final scheme = await ColorScheme.fromImageProvider(
          provider: NetworkImage(user.imageUrl),
          brightness: Brightness.dark,
        );
        final darkBackdrop = Color.alphaBlend(
          scheme.primary.withValues(alpha: 0.25),
          const Color(0xFF120D0C),
        );
        if (!mounted) return;
        setState(() {
          _extractedBackdropColors[user.id] = darkBackdrop;
        });
      } catch (_) {}
    }
  }

  int _wrapIndex(int index) {
    final len = kUserProfiles.length;
    return (index % len + len) % len;
  }

  /// Updates the active index smoothly without forcing a widget recreation
  /// unless re-anchoring from a direct action button.
  void _goToProfile(int targetIndex, {bool reanchor = false}) {
    if (!mounted || kUserProfiles.isEmpty) return;
    final nextIndex = _wrapIndex(targetIndex);
    if (nextIndex == _selectedIndex && !reanchor) return;
    setState(() {
      _selectedIndex = nextIndex;
      if (reanchor) {
        _carouselBaseIndex = nextIndex;
        _carouselEpoch++;
      }
    });
  }

  void _onCarouselValueChanged(double value) {
    if (!mounted || kUserProfiles.isEmpty || !value.isFinite) return;
    const twoPi = 6.283185307179586;
    final stepAngle = twoPi / kUserProfiles.length;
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
    final activeUser = kUserProfiles[_selectedIndex];
    final activeBackdrop =
        _extractedBackdropColors[activeUser.id] ??
            activeUser.fallbackBackdropColor;

    // Major screen coverage: ~90% width so the centered card dominates and
    // neighboring slides peek cleanly from left and right edges.
    final cardWidth = (size.width * 0.90).clamp(300.0, 450.0);

    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.05),
            radius: 1.25,
            colors: [
              activeBackdrop.withValues(alpha: 0.48),
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const _TopBrandBar(),
              const SizedBox(height: 4),
              // Full-width carousel taking the major portion of the screen
              Expanded(
                child: SizedBox(
                  width: size.width,
                  child: CarouselWidget3D(
                    key: ValueKey<int>(_carouselEpoch),
                    radius: size.width * 0.52,
                    childScale: 0.95,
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
                    snapTimeInMillis: 300,
                    perspectiveStrength: 0.001,
                    dragSensitivity: 1.0,
                    children: List.generate(kUserProfiles.length, (position) {
                      final userIndex = _wrapIndex(
                        _carouselBaseIndex + position,
                      );
                      final user = kUserProfiles[userIndex];
                      final isCentered = userIndex == _selectedIndex;
                      final cardBackdrop =
                          _extractedBackdropColors[user.id] ??
                              user.fallbackBackdropColor;

                      return CarouselChild(
                        onTap: () => _goToProfile(userIndex),
                        child: SizedBox(
                          width: cardWidth,
                          child: _SlideCard(
                            user: user,
                            isCentered: isCentered,
                            backdropColor: cardBackdrop,
                            isBookmarked: _bookmarkedIds.contains(user.id),
                            onToggleBookmark: () {
                              setState(() {
                                if (_bookmarkedIds.contains(user.id)) {
                                  _bookmarkedIds.remove(user.id);
                                } else {
                                  _bookmarkedIds.add(user.id);
                                }
                              });
                            },
                            onAdvance: () => _goToProfile(
                              _selectedIndex + 1,
                              reanchor: true,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _BottomNavigationPill(
                activeIndex: _bottomTabIndex,
                avatarUrl: activeUser.imageUrl,
                onSelectTab: (idx) => setState(() => _bottomTabIndex = idx),
              ),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

/// Keeps a fixed layout structure to prevent layout-thrashing hangs during
/// slow or continuous swipes, fading card chrome in/out smoothly on center.
class _SlideCard extends StatelessWidget {
  const _SlideCard({
    required this.user,
    required this.isCentered,
    required this.backdropColor,
    required this.isBookmarked,
    required this.onToggleBookmark,
    required this.onAdvance,
  });

  final UserProfile user;
  final bool isCentered;
  final Color backdropColor;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;
  final VoidCallback onAdvance;

  @override
  Widget build(BuildContext context) {
    final ratio = (user.matchPercent / 100).clamp(0.0, 1.0);
    const animDuration = Duration(milliseconds: 220);

    return AnimatedContainer(
      duration: animDuration,
      curve: Curves.easeOutCubic,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isCentered ? backdropColor : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        boxShadow: isCentered
            ? [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ]
            : const [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedOpacity(
            opacity: isCentered ? 1.0 : 0.0,
            duration: animDuration,
            curve: Curves.easeOutCubic,
            child: IgnorePointer(
              ignoring: !isCentered,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${user.name}, ${user.age}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ),
                        if (user.verified) ...[
                          const SizedBox(width: 7),
                          Container(
                            width: 19,
                            height: 19,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: backdropColor,
                              size: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        SizedBox(
                          width: 34,
                          height: 6,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: LinearProgressIndicator(
                              value: ratio,
                              backgroundColor: Colors.white.withValues(
                                alpha: 0.16,
                              ),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF42C773),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${user.matchPercent}% MATCH / ${user.intentLabel}',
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
                    const SizedBox(height: 11),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _MetadataPill(
                          leading: Text(
                            user.flagEmoji,
                            style: const TextStyle(fontSize: 12),
                          ),
                          label: user.locationLabel,
                        ),
                        _MetadataPill(
                          leading: Icon(
                            Icons.water_drop_rounded,
                            size: 13,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                          label: user.genotype,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    user.imageUrl,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    gaplessPlayback: true,
                    errorBuilder: (_, __, ___) => ColoredBox(
                      color: backdropColor,
                      child: const Center(
                        child: Icon(
                          Icons.portrait_rounded,
                          size: 56,
                          color: Color(0xFF9C847C),
                        ),
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: isCentered ? 1.0 : 0.0,
                    duration: animDuration,
                    curve: Curves.easeOutCubic,
                    child: const DecoratedBox(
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
                  ),
                  AnimatedOpacity(
                    opacity: isCentered ? 1.0 : 0.0,
                    duration: animDuration,
                    curve: Curves.easeOutCubic,
                    child: IgnorePointer(
                      ignoring: !isCentered,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Positioned(
                            top: 16,
                            left: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.introTag,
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
                                    user.badgeText,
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
                                  icon: isBookmarked
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  onTap: onToggleBookmark,
                                ),
                                const SizedBox(width: 10),
                                _GlassCircleAction(
                                  icon: Icons.near_me_rounded,
                                  onTap: onAdvance,
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: onAdvance,
                                  child: Container(
                                    width: 68,
                                    height: 68,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0xFFF6DE94),
                                          Color(0xFFEDAA89),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.28,
                                          ),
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetadataPill extends StatelessWidget {
  const _MetadataPill({required this.leading, required this.label});

  final Widget leading;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.34),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFDAD0CC),
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBrandBar extends StatelessWidget {
  const _TopBrandBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 2),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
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
            height: 42,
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                  gaplessPlayback: true,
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
              curve: Curves.easeOutCubic,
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