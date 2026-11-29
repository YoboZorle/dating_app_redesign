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
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        // Clamp extreme OS text scaling so layout pills and headers stay intact.
        final clampedScaler = mediaQuery.textScaler.clamp(
          minScaleFactor: 0.85,
          maxScaleFactor: 1.2,
        );
        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: clampedScaler),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const SafeSpaceHomeScreen(),
    );
  }
}

/// Computes responsive dimensions and typography from the current viewport size.
class _ResponsiveMetrics {
  _ResponsiveMetrics(Size size)
      : width = size.width,
        height = size.height,
        shortSide = size.shortestSide,
        isCompact = size.width < 360 || size.height < 680,
        isTablet = size.shortestSide >= 600;

  final double width;
  final double height;
  final double shortSide;
  final bool isCompact;
  final bool isTablet;

  // Normalized scale factor across ~360px compact to ~768px+ tablet screens.
  double get scale => ((shortSide - 360.0) / 400.0).clamp(0.0, 1.0);

  double _lerp(double minVal, double maxVal) =>
      minVal + (maxVal - minVal) * scale;

  double get childScale => isTablet ? 0.82 : (isCompact ? 0.96 : 0.95);

  double get baseSlideWidth {
    final factor = isTablet ? 0.62 : (isCompact ? 0.92 : 0.90);
    return (width * factor).clamp(270.0, 520.0);
  }

  double get centeredCardWidth => baseSlideWidth * childScale;

  double get carouselRadius {
    if (isTablet) return (width * 0.42).clamp(280.0, 460.0);
    return (width * (isCompact ? 0.56 : 0.52)).clamp(170.0, 320.0);
  }

  double get topBarHeight => _lerp(40.0, 52.0);
  double get brandFontSize => _lerp(22.0, 30.0);
  double get nameFontSize => _lerp(23.0, 33.0);
  double get metaFontSize => _lerp(9.5, 12.0);
  double get pillFontSize => _lerp(10.5, 13.0);
  double get cardRadius => _lerp(24.0, 34.0);
  double get imageRadius => _lerp(20.0, 28.0);
  double get cardHorizontalPadding => _lerp(14.0, 24.0);
  double get cardTopPadding => _lerp(12.0, 20.0);
  double get headerTopOffset => _lerp(104.0, 132.0);
  double get actionSize => _lerp(42.0, 54.0);
  double get likeSize => _lerp(56.0, 76.0);
  double get bottomSpacing => _lerp(10.0, 22.0);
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
    final metrics = _ResponsiveMetrics(MediaQuery.sizeOf(context));
    final activeUser = kUserProfiles[_selectedIndex];
    final activeBackdrop =
        _extractedBackdropColors[activeUser.id] ??
            activeUser.fallbackBackdropColor;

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
              activeBackdrop.withValues(alpha: 0.78),
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _TopBrandBar(metrics: metrics),
              SizedBox(height: metrics.isCompact ? 2 : 6),
              Expanded(
                child: SizedBox(
                  width: metrics.width,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: metrics.centeredCardWidth,
                            child: _StationaryProfileCard(
                              user: activeUser,
                              backdropColor: activeBackdrop,
                              metrics: metrics,
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: CarouselWidget3D(
                          key: ValueKey<int>(_carouselEpoch),
                          radius: metrics.carouselRadius,
                          childScale: metrics.childScale,
                          onValueChanged: _onCarouselValueChanged,
                          dragEndBehavior: DragEndBehavior.snapToNearest,
                          backgroundTapBehavior:
                          BackgroundTapBehavior.startAndSnapToNearest,
                          childTapBehavior:
                          ChildTapBehavior.stopAndSnapToChild,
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
                          children: List.generate(kUserProfiles.length, (
                              position,
                              ) {
                            final userIndex = _wrapIndex(
                              _carouselBaseIndex + position,
                            );
                            final user = kUserProfiles[userIndex];
                            final isCentered = userIndex == _selectedIndex;

                            return CarouselChild(
                              onTap: () => _goToProfile(userIndex),
                              child: SizedBox(
                                width: metrics.baseSlideWidth,
                                child: _SwipingImageOverlay(
                                  user: user,
                                  isCentered: isCentered,
                                  metrics: metrics,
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
                    ],
                  ),
                ),
              ),
              SizedBox(height: metrics.isCompact ? 4 : 8),
              _BottomNavigationPill(
                activeIndex: _bottomTabIndex,
                avatarUrl: activeUser.imageUrl,
                metrics: metrics,
                onSelectTab: (idx) => setState(() => _bottomTabIndex = idx),
              ),
              SizedBox(height: metrics.bottomSpacing),
            ],
          ),
        ),
      ),
    );
  }
}

class _StationaryProfileCard extends StatelessWidget {
  const _StationaryProfileCard({
    required this.user,
    required this.backdropColor,
    required this.metrics,
  });

  final UserProfile user;
  final Color backdropColor;
  final _ResponsiveMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final ratio = (user.matchPercent / 100).clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(metrics.cardRadius),
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: backdropColor),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        builder: (context, animatedColor, child) {
          final baseColor = animatedColor ?? backdropColor;
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  baseColor,
                  baseColor.withValues(alpha: 0.72),
                  baseColor.withValues(alpha: 0.14),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.34, 0.62, 0.78],
              ),
            ),
            child: child,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                metrics.cardHorizontalPadding,
                metrics.cardTopPadding,
                metrics.cardHorizontalPadding,
                10,
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.08),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Column(
                  key: ValueKey<String>(user.id),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${user.name}, ${user.age}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: metrics.nameFontSize,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ),
                        if (user.verified) ...[
                          const SizedBox(width: 7),
                          Container(
                            width: metrics.pillFontSize + 7,
                            height: metrics.pillFontSize + 7,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: backdropColor,
                              size: metrics.pillFontSize + 1,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        SizedBox(
                          width: (metrics.width * 0.085).clamp(28.0, 44.0),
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
                            style: TextStyle(
                              color: const Color(0xFFD6C8C2),
                              fontSize: metrics.metaFontSize,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _MetadataPill(
                          leading: Text(
                            user.flagEmoji,
                            style: TextStyle(fontSize: metrics.pillFontSize),
                          ),
                          label: user.locationLabel,
                          fontSize: metrics.pillFontSize,
                        ),
                        _MetadataPill(
                          leading: Icon(
                            Icons.water_drop_rounded,
                            size: metrics.pillFontSize + 1,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                          label: user.genotype,
                          fontSize: metrics.pillFontSize,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}

class _SwipingImageOverlay extends StatelessWidget {
  const _SwipingImageOverlay({
    required this.user,
    required this.isCentered,
    required this.metrics,
    required this.isBookmarked,
    required this.onToggleBookmark,
    required this.onAdvance,
  });

  final UserProfile user;
  final bool isCentered;
  final _ResponsiveMetrics metrics;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;
  final VoidCallback onAdvance;

  @override
  Widget build(BuildContext context) {
    const animDuration = Duration(milliseconds: 220);

    return Column(
      children: [
        SizedBox(height: metrics.headerTopOffset),
        Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              metrics.cardHorizontalPadding * 0.6,
              0,
              metrics.cardHorizontalPadding * 0.6,
              metrics.cardHorizontalPadding * 0.6,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(metrics.imageRadius),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    user.imageUrl,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    gaplessPlayback: true,
                    errorBuilder: (_, __, ___) => const ColoredBox(
                      color: Color(0xFF1F1918),
                      child: Center(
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
                            top: 14,
                            left: 14,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.introTag,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: metrics.metaFontSize,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.88),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Text(
                                    user.badgeText,
                                    style: TextStyle(
                                      color: const Color(0xFF1A1412),
                                      fontSize: metrics.pillFontSize,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            left: 12,
                            right: 12,
                            bottom: 12,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                _GlassCircleAction(
                                  icon: isBookmarked
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  size: metrics.actionSize,
                                  onTap: onToggleBookmark,
                                ),
                                const SizedBox(width: 8),
                                _GlassCircleAction(
                                  icon: Icons.near_me_rounded,
                                  size: metrics.actionSize,
                                  onTap: onAdvance,
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: onAdvance,
                                  child: Container(
                                    width: metrics.likeSize,
                                    height: metrics.likeSize,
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
                                    child: Icon(
                                      Icons.favorite_rounded,
                                      color: const Color(0xFF141110),
                                      size: metrics.likeSize * 0.44,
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
        ),
      ],
    );
  }
}

class _MetadataPill extends StatelessWidget {
  const _MetadataPill({
    required this.leading,
    required this.label,
    required this.fontSize,
  });

  final Widget leading;
  final String label;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (fontSize * 0.9).clamp(8.0, 13.0),
        vertical: (fontSize * 0.48).clamp(4.0, 7.0),
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.34),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: const Color(0xFFDAD0CC),
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBrandBar extends StatelessWidget {
  const _TopBrandBar({required this.metrics});

  final _ResponsiveMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: metrics.isTablet ? 28 : 16,
        vertical: 2,
      ),
      child: Row(
        children: [
          Container(
            width: metrics.topBarHeight,
            height: metrics.topBarHeight,
            decoration: const BoxDecoration(
              color: Color(0xFF171717),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.drag_handle_rounded,
              color: Colors.white,
              size: metrics.topBarHeight * 0.46,
            ),
          ),
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'SafeSpace',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w700,
                    fontSize: metrics.brandFontSize,
                    color: const Color(0xFFF3B59B),
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: metrics.topBarHeight + 14,
            height: metrics.topBarHeight,
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 4, top: 6),
                  child: Icon(
                    Icons.shield_outlined,
                    color: Colors.white,
                    size: metrics.topBarHeight * 0.6,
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
                    child: Text(
                      '3/3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: (metrics.metaFontSize - 0.5).clamp(9.0, 11.5),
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
  const _GlassCircleAction({
    required this.icon,
    required this.size,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.24),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        ),
        child: Icon(icon, color: Colors.white, size: size * 0.46),
      ),
    );
  }
}

class _BottomNavigationPill extends StatelessWidget {
  const _BottomNavigationPill({
    required this.activeIndex,
    required this.avatarUrl,
    required this.metrics,
    required this.onSelectTab,
  });

  final int activeIndex;
  final String avatarUrl;
  final _ResponsiveMetrics metrics;
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final iconSize = metrics.isCompact ? 34.0 : 38.0;
    final hPad = metrics.isCompact ? 14.0 : 18.0;
    final vPad = metrics.isCompact ? 8.0 : 10.0;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: metrics.isTablet ? 36 : 16),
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
              width: iconSize,
              height: iconSize,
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
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: iconSize * 0.48,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: metrics.isCompact ? 10 : 14),
          GestureDetector(
            onTap: () => onSelectTab(0),
            child: Icon(
              Icons.grid_view_rounded,
              size: metrics.isCompact ? 20 : 22,
              color: activeIndex == 0
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.28),
            ),
          ),
          SizedBox(width: metrics.isCompact ? 10 : 14),
          GestureDetector(
            onTap: () => onSelectTab(1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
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
                    size: metrics.pillFontSize + 5,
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
                      fontSize: metrics.pillFontSize + 1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: metrics.isCompact ? 10 : 14),
          GestureDetector(
            onTap: () => onSelectTab(2),
            child: Icon(
              Icons.chat_bubble_rounded,
              size: metrics.isCompact ? 19 : 21,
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