import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

/// Computes responsive, full-fit dimensions and typography from viewport size.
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

  double get scale => ((shortSide - 360.0) / 400.0).clamp(0.0, 1.0);

  double _lerp(double minVal, double maxVal) =>
      minVal + (maxVal - minVal) * scale;

  double get childScale => isTablet ? 0.88 : (isCompact ? 0.99 : 0.985);

  double get baseSlideWidth {
    final factor = isTablet ? 0.74 : (isCompact ? 0.975 : 0.96);
    return (width * factor).clamp(290.0, 620.0);
  }

  double get centeredCardWidth => baseSlideWidth * childScale;

  double get carouselRadius {
    if (isTablet) return (width * 0.42).clamp(280.0, 480.0);
    return (width * (isCompact ? 0.48 : 0.45)).clamp(155.0, 290.0);
  }

  double get topBarHeight => _lerp(40.0, 52.0);
  double get brandFontSize => _lerp(22.0, 30.0);
  double get nameFontSize => _lerp(24.0, 34.0);
  double get metaFontSize => _lerp(10.0, 12.5);
  double get pillFontSize => _lerp(11.0, 13.5);
  double get cardRadius => _lerp(24.0, 34.0);
  double get imageRadius => _lerp(20.0, 28.0);
  double get cardHorizontalPadding => _lerp(14.0, 24.0);
  double get cardTopPadding => _lerp(12.0, 20.0);
  double get headerTopOffset => _lerp(104.0, 132.0);
  double get actionSize => _lerp(42.0, 54.0);
  double get likeSize => _lerp(56.0, 76.0);
  double get bottomSpacing => _lerp(8.0, 18.0);
}

class ProfilePrompt {
  const ProfilePrompt({required this.question, required this.answer});

  final String question;
  final String answer;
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
    required this.bio,
    required this.profession,
    required this.faithOrValues,
    required this.relocationPlan,
    required this.livingStyle,
    required this.familyGoals,
    required this.interests,
    required this.prompts,
    required this.imageUrl,
    required this.galleryImages,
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
  final String bio;
  final String profession;
  final String faithOrValues;
  final String relocationPlan;
  final String livingStyle;
  final String familyGoals;
  final List<String> interests;
  final List<ProfilePrompt> prompts;
  final String imageUrl;
  final List<String> galleryImages;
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
    bio:
    'Product designer who loves slow Sunday mornings, jazz vinyl, and intentional conversations leading to marriage.',
    profession: 'Senior Product Designer',
    faithOrValues: 'Faith-grounded & family-oriented',
    relocationPlan: 'Open to relocating within 12 months',
    livingStyle: 'Calm homebody • Hosts family brunch',
    familyGoals: 'Wants 2–3 children',
    interests: ['Jazz Vinyl', 'Interior Design', 'Hosting', 'Morning Walks'],
    prompts: [
      ProfilePrompt(
        question: 'What does a healthy marriage look like to me?',
        answer:
        'Emotional safety, honest communication before bedtime, and choosing each other even on ordinary days.',
      ),
      ProfilePrompt(
        question: 'Green flag I always notice',
        answer:
        'Someone who speaks kindly to service staff, keeps their word, and listens without rushing to fix.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=1000&q=85',
    ],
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
    bio:
    'Architect with a soft spot for coastal road trips, family dinners, and building a peaceful, intentional home.',
    profession: 'Residential Architect',
    faithOrValues: 'Purpose-driven & respectful',
    relocationPlan: 'Flexible between Accra & diaspora',
    livingStyle: 'Balanced • Loves sunlit spaces',
    familyGoals: 'Wants 2 children',
    interests: ['Architecture', 'Coastal Drives', 'Cooking', 'Art Galleries'],
    prompts: [
      ProfilePrompt(
        question: 'How I show care in a relationship',
        answer:
        'Thoughtful little details, remembering what matters to you, and showing up consistently.',
      ),
      ProfilePrompt(
        question: 'Our ideal weekend together',
        answer:
        'Farmers market in the morning, slow lunch by the ocean, and planning our next trip.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=1000&q=85',
    ],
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
    bio:
    'Creative director & hospitality lover looking for genuine partnership, warmth, shared values, and lasting joy.',
    profession: 'Creative Director',
    faithOrValues: 'Values grace, loyalty & partnership',
    relocationPlan: 'Open after courtship & engagement',
    livingStyle: 'Warm, expressive & organized',
    familyGoals: 'Wants 2–3 children',
    interests: ['Fine Dining', 'Travel', 'Photography', 'Pilates'],
    prompts: [
      ProfilePrompt(
        question: 'My timeline & readiness for marriage',
        answer:
        'Ready for a clear, respectful courtship with marriage within two years once our values align.',
      ),
      ProfilePrompt(
        question: 'What brings peace to my week',
        answer:
        'Good music, candid talks with loved ones, and a tidy space to unwind.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=1000&q=85',
    ],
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
    bio:
    'Pharmacist & bookworm. Value loyalty, humor, clear intentions, and building a strong foundation together.',
    profession: 'Clinical Pharmacist',
    faithOrValues: 'Anchored in faith & family',
    relocationPlan: 'Open to relocation for the right match',
    livingStyle: 'Grounded, warm & steady',
    familyGoals: 'Wants 3 children',
    interests: ['Reading', 'Wellness', 'Board Games', 'Family Roots'],
    prompts: [
      ProfilePrompt(
        question: 'Non-negotiables in a life partner',
        answer:
        'Integrity, kindness under pressure, and a genuine desire to build a team.',
      ),
      ProfilePrompt(
        question: 'A value I never compromise on',
        answer:
        'Respecting each other’s families while protecting the peace of our own home.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1523824921871-d6f1a15151f1?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=1000&q=85',
    ],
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
    bio:
    'Brand strategist & weekend runner who enjoys thoughtful travel, deep laughter, and a supportive marriage.',
    profession: 'Brand Strategist',
    faithOrValues: 'Faith-led & intentional',
    relocationPlan: 'Open to East Africa or abroad',
    livingStyle: 'Active mornings • Cozy evenings',
    familyGoals: 'Wants 2 children',
    interests: ['Running', 'Coffee Shops', 'Storytelling', 'Hiking'],
    prompts: [
      ProfilePrompt(
        question: 'What I bring to a marriage',
        answer:
        'Encouragement, emotional maturity, good humor, and a steady partner through every season.',
      ),
      ProfilePrompt(
        question: 'First-date vibe I love',
        answer:
        'Somewhere relaxed with great conversation where we can actually hear each other.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1521146764736-56c929d59c83?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=1000&q=85',
    ],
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
    bio:
    'Finance analyst with a warm heart, strong family ties, and a clear vision for a loving, faith-centered home.',
    profession: 'Financial Analyst',
    faithOrValues: 'Tradition-minded & modern',
    relocationPlan: 'UK-based • Open long-term',
    livingStyle: 'Thoughtful planner • Loves music',
    familyGoals: 'Wants 2–3 children',
    interests: ['Afrobeats & Soul', 'Brunch', 'Finance & Books', 'Tennis'],
    prompts: [
      ProfilePrompt(
        question: 'How we grow stronger over time',
        answer:
        'Praying together, staying curious about each other, and never letting pride win an argument.',
      ),
      ProfilePrompt(
        question: 'Something that always makes me smile',
        answer:
        'Shared inside jokes and spontaneous Sunday drives.',
      ),
    ],
    imageUrl:
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=900&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=1000&q=85',
      'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&w=1000&q=85',
    ],
    fallbackBackdropColor: Color(0xFF23181A),
  ),
];

/// Smooth custom flight builder so the Hero photo keeps rounded corners and a
/// subtle lift mid-transition.
Widget _smoothPhotoFlightShuttle(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection flightDirection,
    BuildContext fromHeroContext,
    BuildContext toHeroContext,
    ) {
  final curved = CurvedAnimation(
    parent: animation,
    curve: Curves.fastOutSlowIn,
  );
  return AnimatedBuilder(
    animation: curved,
    builder: (context, _) {
      final radius = Tween<double>(begin: 24.0, end: 32.0).evaluate(curved);
      final elevation = Tween<double>(begin: 0.0, end: 18.0).evaluate(curved);
      String url = '';
      final toChild = (toHeroContext.widget as Hero).child;
      if (toChild is ClipRRect && toChild.child is Image) {
        final provider = (toChild.child as Image).image;
        if (provider is NetworkImage) {
          url = provider.url;
        }
      }
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: elevation,
              offset: Offset(0, elevation * 0.4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          gaplessPlayback: true,
        ),
      );
    },
  );
}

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

  double? _anchorCarouselValue;
  double _accumulatedSteps = 0;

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
      for (final galleryUrl in user.galleryImages) {
        precacheImage(NetworkImage(galleryUrl), context);
      }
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

  void _setActiveProfile(int nextIndex, {bool haptic = true}) {
    final wrapped = _wrapIndex(nextIndex);
    if (wrapped == _selectedIndex) return;
    if (haptic) {
      HapticFeedback.selectionClick();
    }
    setState(() {
      _selectedIndex = wrapped;
    });
  }

  void _advanceToProfile(int targetIndex) {
    if (!mounted || kUserProfiles.isEmpty) return;
    final nextIndex = _wrapIndex(targetIndex);
    HapticFeedback.lightImpact();
    setState(() {
      _selectedIndex = nextIndex;
      _carouselBaseIndex = nextIndex;
      _anchorCarouselValue = null;
      _accumulatedSteps = 0;
      _carouselEpoch++;
    });
  }

  void _toggleBookmark(String userId) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_bookmarkedIds.contains(userId)) {
        _bookmarkedIds.remove(userId);
      } else {
        _bookmarkedIds.add(userId);
      }
    });
  }

  Future<void> _openHeroPreview(UserProfile user, Color backdropColor) async {
    HapticFeedback.mediumImpact();
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        reverseTransitionDuration: const Duration(milliseconds: 440),
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: ProfilePreviewScreen(
              user: user,
              backdropColor: backdropColor,
              isBookmarked: _bookmarkedIds.contains(user.id),
              onToggleBookmark: () => _toggleBookmark(user.id),
              onLikeAndNext: () {
                Navigator.of(context).pop();
                _advanceToProfile(_selectedIndex + 1);
              },
            ),
          );
        },
      ),
    );
  }

  void _onCarouselValueChanged(double value) {
    if (!mounted || kUserProfiles.isEmpty || !value.isFinite) return;

    _anchorCarouselValue ??= value;
    const twoPi = 6.283185307179586;
    final stepAngle = twoPi / kUserProfiles.length;

    final deltaAngle = value - _anchorCarouselValue!;
    final rawSteps = -(deltaAngle / stepAngle);

    final biasedSteps = rawSteps >= 0
        ? (rawSteps + (rawSteps > 0.35 ? 0.16 : 0.0)).floorToDouble()
        : (rawSteps - (rawSteps < -0.35 ? 0.16 : 0.0)).ceilToDouble();

    _accumulatedSteps = biasedSteps;
    final nextIndex = _wrapIndex(
      _carouselBaseIndex + _accumulatedSteps.round(),
    );

    if (nextIndex != _selectedIndex) {
      _setActiveProfile(nextIndex);
    }
  }

  Widget _buildMarriageCarouselStage(
      _ResponsiveMetrics metrics,
      UserProfile activeUser,
      Color activeBackdrop,
      ) {
    return Column(
      children: [
        SizedBox(height: metrics.isCompact ? 2 : 4),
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
                    childTapBehavior: ChildTapBehavior.stopAndSnapToChild,
                    isDragInteractive: true,
                    onlyRenderForeground: false,
                    clockwise: false,
                    backgroundBlur: 0,
                    spinWhileRotating: false,
                    shouldRotate: false,
                    timeForFullRevolution: 24000,
                    snapTimeInMillis: 240,
                    perspectiveStrength: 0.0011,
                    dragSensitivity: 1.65,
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
                        onTap: () {
                          if (isCentered) {
                            _openHeroPreview(user, cardBackdrop);
                          } else {
                            _advanceToProfile(userIndex);
                          }
                        },
                        child: SizedBox(
                          width: metrics.baseSlideWidth,
                          child: _SwipingImageOverlay(
                            user: user,
                            isCentered: isCentered,
                            metrics: metrics,
                            isBookmarked: _bookmarkedIds.contains(user.id),
                            onImageTap: () {
                              if (isCentered) {
                                _openHeroPreview(user, cardBackdrop);
                              } else {
                                _advanceToProfile(userIndex);
                              }
                            },
                            onToggleBookmark: () => _toggleBookmark(user.id),
                            onAdvance: () => _advanceToProfile(_selectedIndex + 1),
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
        SizedBox(height: metrics.isCompact ? 4 : 6),
      ],
    );
  }

  Widget _buildSecondaryTabView(
      int tabIndex,
      _ResponsiveMetrics metrics,
      UserProfile activeUser,
      Color activeBackdrop,
      ) {
    if (tabIndex == 0) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: metrics.cardHorizontalPadding,
          vertical: 12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'YOUR MARRIAGE PROFILE & SAVED MATCHES',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: metrics.metaFontSize,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: activeBackdrop.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: metrics.isCompact ? 26 : 32,
                    backgroundImage: NetworkImage(activeUser.imageUrl),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${activeUser.name}, ${activeUser.age}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: metrics.nameFontSize - 3,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${activeUser.genotype} • ${activeUser.intentLabel}',
                          style: TextStyle(
                            color: const Color(0xFFF6DE94),
                            fontSize: metrics.metaFontSize,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _PressScaleButton(
                    onTap: () => setState(() => _bottomTabIndex = 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Explore',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                itemCount: kUserProfiles.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final profile = kUserProfiles[index];
                  final saved = _bookmarkedIds.contains(profile.id);
                  return ListTile(
                    onTap: () {
                      _advanceToProfile(index);
                      setState(() => _bottomTabIndex = 1);
                    },
                    tileColor: Colors.white.withValues(alpha: 0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(profile.imageUrl),
                    ),
                    title: Text(
                      '${profile.name}, ${profile.age} • ${profile.matchPercent}% Match',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${profile.locationLabel} • ${profile.genotype}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.68),
                        fontSize: 12,
                      ),
                    ),
                    trailing: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.chevron_right_rounded,
                      color: saved ? const Color(0xFFF6DE94) : Colors.white54,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: metrics.cardHorizontalPadding,
        vertical: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'INTENTIONAL CONVERSATIONS',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.65),
              fontSize: metrics.metaFontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: kUserProfiles.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final profile = kUserProfiles[index];
                final cardBackdrop =
                    _extractedBackdropColors[profile.id] ??
                        profile.fallbackBackdropColor;
                return ListTile(
                  onTap: () => _openHeroPreview(profile, cardBackdrop),
                  tileColor: Colors.white.withValues(alpha: 0.06),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(profile.imageUrl),
                  ),
                  title: Text(
                    profile.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    profile.prompts.first.answer,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 12,
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6DE94).withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${profile.matchPercent}%',
                      style: const TextStyle(
                        color: Color(0xFFF6DE94),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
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
      body: SizedBox.expand(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 360),
          curve: Curves.easeOutQuart,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.05),
              radius: 1.35,
              colors: [
                activeBackdrop.withValues(alpha: 0.82),
                Colors.black,
              ],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _TopBrandBar(metrics: metrics),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.025),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: KeyedSubtree(
                      key: ValueKey<int>(_bottomTabIndex),
                      child: _bottomTabIndex == 1
                          ? _buildMarriageCarouselStage(
                        metrics,
                        activeUser,
                        activeBackdrop,
                      )
                          : _buildSecondaryTabView(
                        _bottomTabIndex,
                        metrics,
                        activeUser,
                        activeBackdrop,
                      ),
                    ),
                  ),
                ),
                _BottomNavigationPill(
                  activeIndex: _bottomTabIndex,
                  avatarUrl: activeUser.imageUrl,
                  metrics: metrics,
                  onSelectTab: (idx) {
                    if (idx == _bottomTabIndex) return;
                    HapticFeedback.selectionClick();
                    setState(() => _bottomTabIndex = idx);
                  },
                ),
                SizedBox(height: metrics.bottomSpacing),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Full scrollable preview screen entered via Hero transition when tapping a
/// centered profile image, featuring multiple gallery images that open
/// full-screen on tap, plus marriageable details & prompts.
class ProfilePreviewScreen extends StatefulWidget {
  const ProfilePreviewScreen({
    super.key,
    required this.user,
    required this.backdropColor,
    required this.isBookmarked,
    required this.onToggleBookmark,
    required this.onLikeAndNext,
  });

  final UserProfile user;
  final Color backdropColor;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;
  final VoidCallback onLikeAndNext;

  @override
  State<ProfilePreviewScreen> createState() => _ProfilePreviewScreenState();
}

class _ProfilePreviewScreenState extends State<ProfilePreviewScreen> {
  late bool _bookmarked;
  int _activePhotoIndex = 0;

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.isBookmarked;
  }

  void _handleBookmarkTap() {
    widget.onToggleBookmark();
    setState(() => _bookmarked = !_bookmarked);
  }

  Future<void> _openFullScreenGallery(int initialIndex) async {
    HapticFeedback.mediumImpact();
    final photos = widget.user.galleryImages.isNotEmpty
        ? widget.user.galleryImages
        : <String>[widget.user.imageUrl];

    final updatedIndex = await Navigator.of(context).push<int>(
      PageRouteBuilder<int>(
        opaque: false,
        transitionDuration: const Duration(milliseconds: 340),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: FullScreenPhotoViewer(
              userName: widget.user.name,
              photos: photos,
              initialIndex: initialIndex,
            ),
          );
        },
      ),
    );

    if (updatedIndex != null && mounted) {
      setState(() => _activePhotoIndex = updatedIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final metrics = _ResponsiveMetrics(MediaQuery.sizeOf(context));
    final user = widget.user;
    final backdropColor = widget.backdropColor;
    final ratio = (user.matchPercent / 100).clamp(0.0, 1.0);
    final heroHeight = (metrics.height * (metrics.isTablet ? 0.50 : 0.54))
        .clamp(310.0, 520.0);
    final photos = user.galleryImages.isNotEmpty
        ? user.galleryImages
        : <String>[user.imageUrl];
    final currentHeroUrl = photos[_activePhotoIndex.clamp(0, photos.length - 1)];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.35),
              radius: 1.4,
              colors: [
                backdropColor.withValues(alpha: 0.88),
                Colors.black,
              ],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    metrics.cardHorizontalPadding,
                    8,
                    metrics.cardHorizontalPadding,
                    8,
                  ),
                  child: Row(
                    children: [
                      _PressScaleButton(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          width: metrics.topBarHeight,
                          height: metrics.topBarHeight,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          user.introTag,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.78),
                            fontSize: metrics.metaFontSize,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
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
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      metrics.cardHorizontalPadding,
                      4,
                      metrics.cardHorizontalPadding,
                      110,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () =>
                              _openFullScreenGallery(_activePhotoIndex),
                          child: SizedBox(
                            height: heroHeight,
                            width: double.infinity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Hero(
                                  tag: 'profile-photo-${user.id}',
                                  flightShuttleBuilder:
                                  _smoothPhotoFlightShuttle,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      metrics.cardRadius,
                                    ),
                                    child: Image.network(
                                      currentHeroUrl,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                      alignment: Alignment.topCenter,
                                      gaplessPlayback: true,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(
                                        alpha: 0.56,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.white.withValues(
                                          alpha: 0.16,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.fullscreen_rounded,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${_activePhotoIndex + 1}/${photos.length}',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: metrics.metaFontSize,
                                            fontWeight: FontWeight.w700,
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
                        const SizedBox(height: 12),
                        SizedBox(
                          height: metrics.isTablet ? 96 : 78,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            itemCount: photos.length,
                            separatorBuilder: (_, __) =>
                            const SizedBox(width: 10),
                            itemBuilder: (context, idx) {
                              final isSelected = idx == _activePhotoIndex;
                              final thumbSize = metrics.isTablet ? 90.0 : 72.0;
                              return GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  if (isSelected) {
                                    _openFullScreenGallery(idx);
                                  } else {
                                    setState(() => _activePhotoIndex = idx);
                                  }
                                },
                                onDoubleTap: () => _openFullScreenGallery(idx),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  curve: Curves.easeOutCubic,
                                  width: thumbSize,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected
                                          ? const Color(0xFFF6DE94)
                                          : Colors.white.withValues(alpha: 0.16),
                                      width: isSelected ? 2.2 : 1.0,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Image.network(
                                          photos[idx],
                                          fit: BoxFit.cover,
                                          alignment: Alignment.topCenter,
                                          gaplessPlayback: true,
                                        ),
                                        if (!isSelected)
                                          ColoredBox(
                                            color: Colors.black.withValues(
                                              alpha: 0.34,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                '${user.name}, ${user.age}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: metrics.nameFontSize + 2,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.6,
                                ),
                              ),
                            ),
                            if (user.verified) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 21,
                                height: 21,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check_rounded,
                                  color: backdropColor,
                                  size: 14,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            SizedBox(
                              width: 42,
                              height: 6,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  backgroundColor: Colors.white.withValues(
                                    alpha: 0.16,
                                  ),
                                  valueColor:
                                  const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF42C773),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${user.matchPercent}% MATCH / ${user.intentLabel}',
                                style: TextStyle(
                                  color: const Color(0xFFD6C8C2),
                                  fontSize: metrics.metaFontSize,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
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
                            _MetadataPill(
                              leading: Icon(
                                Icons.work_outline_rounded,
                                size: metrics.pillFontSize + 1,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                              label: user.profession,
                              fontSize: metrics.pillFontSize,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          user.bio,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.88),
                            fontSize: metrics.pillFontSize + 1.5,
                            height: 1.48,
                          ),
                        ),
                        const SizedBox(height: 18),
                        _SectionCard(
                          backdropColor: backdropColor,
                          title: 'MARRIAGE & FOUNDATION',
                          children: [
                            _DetailRow(
                              icon: Icons.favorite_border_rounded,
                              label: 'Timeline',
                              value: user.intentLabel,
                              fontSize: metrics.pillFontSize,
                            ),
                            _DetailRow(
                              icon: Icons.self_improvement_rounded,
                              label: 'Values',
                              value: user.faithOrValues,
                              fontSize: metrics.pillFontSize,
                            ),
                            _DetailRow(
                              icon: Icons.flight_takeoff_rounded,
                              label: 'Relocation',
                              value: user.relocationPlan,
                              fontSize: metrics.pillFontSize,
                            ),
                            _DetailRow(
                              icon: Icons.home_outlined,
                              label: 'Home & Lifestyle',
                              value: user.livingStyle,
                              fontSize: metrics.pillFontSize,
                            ),
                            _DetailRow(
                              icon: Icons.child_care_outlined,
                              label: 'Family Vision',
                              value: user.familyGoals,
                              fontSize: metrics.pillFontSize,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ...user.prompts.map(
                              (prompt) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _PromptCard(
                              backdropColor: backdropColor,
                              prompt: prompt,
                              fontSize: metrics.pillFontSize,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'SHARED INTERESTS',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: metrics.metaFontSize,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: user.interests
                              .map(
                                (item) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withValues(
                                    alpha: 0.1,
                                  ),
                                ),
                              ),
                              child: Text(
                                item,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: metrics.pillFontSize,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                              .toList(),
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            metrics.cardHorizontalPadding,
            8,
            metrics.cardHorizontalPadding,
            14,
          ),
          child: Row(
            children: [
              _PressScaleButton(
                onTap: _handleBookmarkTap,
                child: Container(
                  width: metrics.actionSize + 6,
                  height: metrics.actionSize + 6,
                  decoration: BoxDecoration(
                    color: const Color(0xFF171717),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                  ),
                  child: Icon(
                    _bookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PressScaleButton(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    height: metrics.actionSize + 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFF171717),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.16),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Back to Carousel',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: metrics.pillFontSize + 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _PressScaleButton(
                onTap: widget.onLikeAndNext,
                pressedScale: 0.90,
                child: Container(
                  width: metrics.likeSize,
                  height: metrics.likeSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFF6DE94), Color(0xFFEDAA89)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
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
      ),
    );
  }
}

/// Full-screen swipeable & pinch-to-zoom gallery for viewing all user photos.
class FullScreenPhotoViewer extends StatefulWidget {
  const FullScreenPhotoViewer({
    super.key,
    required this.userName,
    required this.photos,
    required this.initialIndex,
  });

  final String userName;
  final List<String> photos;
  final int initialIndex;

  @override
  State<FullScreenPhotoViewer> createState() => _FullScreenPhotoViewerState();
}

class _FullScreenPhotoViewerState extends State<FullScreenPhotoViewer> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.photos.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.96),
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: widget.photos.length,
              onPageChanged: (index) {
                HapticFeedback.selectionClick();
                setState(() => _currentIndex = index);
              },
              itemBuilder: (context, index) {
                return InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 3.5,
                  child: Center(
                    child: Image.network(
                      widget.photos[index],
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                    ),
                  ),
                );
              },
            ),
            Positioned(
              top: 10,
              left: 16,
              right: 16,
              child: Row(
                children: [
                  _PressScaleButton(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      Navigator.of(context).pop(_currentIndex);
                    },
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.userName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      '${_currentIndex + 1} / ${widget.photos.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 22,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.photos.length, (idx) {
                  final active = idx == _currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFFF6DE94)
                          : Colors.white.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.backdropColor,
    required this.title,
    required this.children,
  });

  final Color backdropColor;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backdropColor.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFF6DE94),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.fontSize,
  });

  final IconData icon;
  final String label;
  final String value;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 17,
            color: Colors.white.withValues(alpha: 0.72),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.62),
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.94),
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

class _PromptCard extends StatelessWidget {
  const _PromptCard({
    required this.backdropColor,
    required this.prompt,
    required this.fontSize,
  });

  final Color backdropColor;
  final ProfilePrompt prompt;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          Colors.white.withValues(alpha: 0.04),
          backdropColor.withValues(alpha: 0.45),
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            prompt.question,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.68),
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            prompt.answer,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize + 2,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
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
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutQuart,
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
                duration: const Duration(milliseconds: 200),
                switchInCurve: Curves.easeOutQuart,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.06),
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
                          width: (metrics.width * 0.09).clamp(30.0, 46.0),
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
    required this.onImageTap,
    required this.onToggleBookmark,
    required this.onAdvance,
  });

  final UserProfile user;
  final bool isCentered;
  final _ResponsiveMetrics metrics;
  final bool isBookmarked;
  final VoidCallback onImageTap;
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
              metrics.cardHorizontalPadding * 0.55,
              0,
              metrics.cardHorizontalPadding * 0.55,
              metrics.cardHorizontalPadding * 0.55,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onImageTap,
                  child: Hero(
                    tag: 'profile-photo-${user.id}',
                    flightShuttleBuilder: _smoothPhotoFlightShuttle,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(metrics.imageRadius),
                      child: Image.network(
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
                    ),
                  ),
                ),
                AnimatedOpacity(
                  opacity: isCentered ? 0.0 : 1.0,
                  duration: animDuration,
                  curve: Curves.easeOutQuart,
                  child: IgnorePointer(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(metrics.imageRadius),
                      child: ColoredBox(
                        color: Colors.black.withValues(alpha: 0.56),
                      ),
                    ),
                  ),
                ),
                AnimatedOpacity(
                  opacity: isCentered ? 1.0 : 0.0,
                  duration: animDuration,
                  curve: Curves.easeOutQuart,
                  child: IgnorePointer(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(metrics.imageRadius),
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
                  ),
                ),
                AnimatedOpacity(
                  opacity: isCentered ? 1.0 : 0.0,
                  duration: animDuration,
                  curve: Curves.easeOutQuart,
                  child: IgnorePointer(
                    ignoring: !isCentered,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned(
                          top: 14,
                          left: 14,
                          child: GestureDetector(
                            onTap: onImageTap,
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
                        ),
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _PressScaleButton(
                                onTap: onToggleBookmark,
                                child: Container(
                                  width: metrics.actionSize,
                                  height: metrics.actionSize,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.24),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.22,
                                      ),
                                    ),
                                  ),
                                  child: Icon(
                                    isBookmarked
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    color: Colors.white,
                                    size: metrics.actionSize * 0.46,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              _PressScaleButton(
                                onTap: onAdvance,
                                child: Container(
                                  width: metrics.actionSize,
                                  height: metrics.actionSize,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.24),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.22,
                                      ),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.near_me_rounded,
                                    color: Colors.white,
                                    size: metrics.actionSize * 0.46,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              _PressScaleButton(
                                onTap: onAdvance,
                                pressedScale: 0.90,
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
      ],
    );
  }
}

class _PressScaleButton extends StatefulWidget {
  const _PressScaleButton({
    required this.child,
    required this.onTap,
    this.pressedScale = 0.92,
  });

  final Widget child;
  final VoidCallback onTap;
  final double pressedScale;

  @override
  State<_PressScaleButton> createState() => _PressScaleButtonState();
}

class _PressScaleButtonState extends State<_PressScaleButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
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
        horizontal: metrics.isTablet ? 24 : 12,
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

/// Smooth bottom navigation pill with fluid highlight expansion, active dot,
/// and responsive spacing across screen sizes.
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
    final avatarSize = metrics.isCompact ? 34.0 : 38.0;
    final hPad = metrics.isCompact ? 14.0 : 18.0;
    final vPad = metrics.isCompact ? 8.0 : 10.0;
    final gap = metrics.isCompact ? 8.0 : 12.0;

    return SafeArea(
      top: false,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: metrics.isTablet ? 32 : 12),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF121212).withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(42),
          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PressScaleButton(
              onTap: () => onSelectTab(0),
              pressedScale: 0.93,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    width: avatarSize,
                    height: avatarSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: activeIndex == 0
                            ? const Color(0xFFF6DE94)
                            : Colors.white.withValues(alpha: 0.25),
                        width: activeIndex == 0 ? 2.0 : 1.0,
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
                          size: avatarSize * 0.48,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: activeIndex == 0 ? 12 : 0,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6DE94),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: gap),
            _PressScaleButton(
              onTap: () => onSelectTab(0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                child: Icon(
                  Icons.grid_view_rounded,
                  size: metrics.isCompact ? 20 : 22,
                  color: activeIndex == 0
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.34),
                ),
              ),
            ),
            SizedBox(width: gap),
            _PressScaleButton(
              onTap: () => onSelectTab(1),
              pressedScale: 0.96,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.fastOutSlowIn,
                padding: EdgeInsets.symmetric(
                  horizontal: activeIndex == 1 ? hPad + 2 : hPad,
                  vertical: vPad,
                ),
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
                      activeIndex == 1
                          ? Icons.local_fire_department_rounded
                          : Icons.local_fire_department_outlined,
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
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: gap),
            _PressScaleButton(
              onTap: () => onSelectTab(2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    child: Icon(
                      activeIndex == 2
                          ? Icons.chat_bubble_rounded
                          : Icons.chat_bubble_outline_rounded,
                      size: metrics.isCompact ? 19 : 21,
                      color: activeIndex == 2
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.34),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: activeIndex == 2 ? 12 : 0,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6DE94),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
