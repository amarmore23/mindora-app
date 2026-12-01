import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'mindora_light_splash_screen.dart';
import 'parent_chatbot_screen.dart';
import 'learning_videos_screen.dart';
import 'daily_task_challenge_screen.dart';
import 'homework_screen.dart';
import 'game_content_bank.dart';
import 'widgets/mindora_3d_background.dart';

void main() {
  runApp(const MindoraApp());
}

enum GameMode {
  colour,
  shape,
  counting,
  animal,
  drawing,
  pair,
  maths,
  spelling,
  quiz,
  science,
  puzzle,
  eco,
}

class GameItem {
  final String title;
  final String subtitle;
  final String infoTip;
  final IconData icon;
  final List<Color> colors;
  final GameMode mode;

  const GameItem({
    required this.title,
    required this.subtitle,
    required this.infoTip,
    required this.icon,
    required this.colors,
    required this.mode,
  });
}

class MindoraApp extends StatelessWidget {
  const MindoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora - Play. Learn. Grow.',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const MindoraLightSplashScreen(
        nextScreen: ChooseYourAgeScreen(),
      ),
    );
  }
}

// 1. ANIMATED 3D SPLASH SCREEN

class MindoraSplashScreen extends StatefulWidget {
  const MindoraSplashScreen({super.key});

  @override
  State<MindoraSplashScreen> createState() => _MindoraSplashScreenState();
}

class _MindoraSplashScreenState extends State<MindoraSplashScreen>
    with SingleTickerProviderStateMixin {
  double _progress = 0.0;
  Timer? _timer;
  late final AnimationController _motionController;

  @override
  void initState() {
    super.initState();
    _motionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    _timer = Timer.periodic(
      const Duration(milliseconds: 45),
          (timer) {
        if (!mounted) return;
        setState(() {
          _progress = (_progress + 0.022).clamp(0.0, 1.0);
        });
        if (_progress >= 1.0) {
          timer.cancel();
          _goToAgeScreen();
        }
      },
    );
  }

  void _goToAgeScreen() {
    _timer?.cancel();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, _) => const ChooseYourAgeScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.94, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
              ),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 450),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _motionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _goToAgeScreen,
      child: Scaffold(
        body: _AnimatedWorldBackground(
          controller: _motionController,
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _BouncyBadge(
                        controller: _motionController,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFF3B0), Color(0xFFFFC837)],
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.white, width: 2.5),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x661E3A8A),
                                offset: Offset(0, 5),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.auto_awesome,
                                color: Color(0xFFEA580C),
                                size: 17,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'PLAY WORLD  •  AGES 1 – 10',
                                style: TextStyle(
                                  color: Color(0xFF1E293B),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          AnimatedBuilder(
                            animation: _motionController,
                            builder: (context, child) {
                              final t = _motionController.value * 2 * math.pi;
                              final dy = math.sin(t) * 9;
                              final tilt = math.cos(t) * 0.04;
                              return Transform.translate(
                                offset: Offset(0, dy),
                                child: Transform.rotate(
                                  angle: tilt,
                                  child: child,
                                ),
                              );
                            },
                            child: const _Glossy3DHabitatEmblem(),
                          ),
                          const SizedBox(height: 20),
                          const _ComicTitleText(
                            text: 'Mindora',
                            fontSize: 54,
                            fillColor: Color(0xFFFFD426),
                            strokeColor: Color(0xFF1D4ED8),
                            strokeWidth: 8,
                          ),
                          const _ComicTitleText(
                            text: 'Play. Learn. Grow.',
                            fontSize: 22,
                            fillColor: Color(0xFFFFE047),
                            strokeColor: Color(0xFF1E3A8A),
                            strokeWidth: 5,
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.95),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF93C5FD),
                                width: 2.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x331E3A8A),
                                  offset: Offset(0, 5),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: const Text(
                              'Tap anywhere to jump straight into adventure!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF0F172A),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            height: 24,
                            width: double.infinity,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(0xFF1E3A8A),
                                width: 2.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x441E3A8A),
                                  offset: Offset(0, 4),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: _progress.clamp(0.08, 1.0),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF38BDF8),
                                          Color(0xFF2563EB),
                                          Color(0xFF7C3AED),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Launching Magic... ${(_progress * 100).round()}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                              shadows: [
                                Shadow(
                                  color: Color(0x880F172A),
                                  offset: Offset(0, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 2. CHOOSE AGE SCREEN

class ChooseYourAgeScreen extends StatefulWidget {
  const ChooseYourAgeScreen({super.key});

  @override
  State<ChooseYourAgeScreen> createState() => _ChooseYourAgeScreenState();
}

class _ChooseYourAgeScreenState extends State<ChooseYourAgeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  void _openAgeHub(BuildContext context, bool isLittleLearners) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, animation, _) => ActivityHubScreen(
          isLittleLearners: isLittleLearners,
        ),
        transitionsBuilder: (_, animation, _, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
          );
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.08, 0.04),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 380),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Mindora3DBackground(
        theme: MindoraBgTheme.explore,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: IgnorePointer(
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF4ADE80).withValues(alpha: 0.0),
                        const Color(0xFF22C55E).withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _QuitCircleButton3D(
                              onTap: () => SystemNavigator.pop(),
                            ),
                            _BouncyBadge(
                              controller: _floatController,
                              child: Container(
                                width: 104,
                                height: 96,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(32),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFFFFE066),
                                      Color(0xFF9333EA),
                                      Color(0xFF2563EB),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2.5,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0xFF1E1B4B),
                                      offset: Offset(0, 5),
                                      blurRadius: 0,
                                    ),
                                    BoxShadow(
                                      color: Color(0x400F172A),
                                      offset: Offset(0, 9),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(28),
                                    gradient: const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFFFFFFFF),
                                        Color(0xFFEFF6FF),
                                      ],
                                    ),
                                  ),
                                  child: const Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.auto_awesome_rounded,
                                        color: Color(0xFFF59E0B),
                                        size: 15,
                                      ),
                                      Text(
                                        'MINDORA',
                                        style: TextStyle(
                                          color: Color(0xFF1E1B4B),
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                      Text(
                                        'Play • Learn • Grow',
                                        style: TextStyle(
                                          color: Color(0xFF1E293B),
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 48,
                              height: 48,
                              alignment: Alignment.center,
                              child: const Text(
                                '⭐',
                                style: TextStyle(fontSize: 32),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const _ComicTitleText(
                          text: "Let's Explore!",
                          fontSize: 34,
                          fillColor: Color(0xFFFFD426),
                          strokeColor: Color(0xFF312E81),
                          strokeWidth: 6,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4C1D95)
                                .withValues(alpha: 0.78),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.55),
                              width: 1.5,
                            ),
                          ),
                          child: const Text(
                            'Pick your 3D learning adventure',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        AnimatedBuilder(
                          animation: _floatController,
                          builder: (context, child) {
                            final phase = _floatController.value * 2 * math.pi;
                            final bob = math.sin(phase) * 6;
                            final tiltY = math.sin(phase) * 0.06;
                            return Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..setEntry(3, 2, 0.0012)
                                ..translateByDouble(0.0, bob, 0.0, 1.0)
                                ..rotateY(tiltY),
                              child: child,
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFFFFFFFF),
                                  Color(0xFFFFF6CC),
                                  Color(0xFFFFDDF0),
                                  Color(0xFFE2DEFF),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white,
                                width: 3.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0xFF312E81),
                                  offset: Offset(0, 7),
                                  blurRadius: 0,
                                ),
                                BoxShadow(
                                  color: Color(0x2E0F172A),
                                  blurRadius: 16,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                const Text(
                                  '🧒🏻',
                                  style: TextStyle(fontSize: 54),
                                ),
                                const Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        'Your Learning\nBuddies!',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0xFF2E1065),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                          height: 1.12,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        'Play • Discover • Earn Stars',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0xFF1E293B),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Text(
                                  '🐼',
                                  style: TextStyle(fontSize: 54),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        _RichAgeCard(
                          title: 'Little Learners',
                          ageLabel: '1 – 5 Years',
                          description:
                          'Colours, shapes, animal sounds & counting',
                          topColor: const Color(0xFFFFF59D),
                          bottomColor: const Color(0xFFFFC107),
                          borderColor: const Color(0xFFF59E0B),
                          shadowColor: const Color(0xFFD97706),
                          badgeColor: const Color(0xFFEA580C),
                          heroIcon: Icons.directions_car_rounded,
                          heroGradient: const [
                            Color(0xFFFF85B3),
                            Color(0xFFE11D6C),
                          ],
                          onTap: () => _openAgeHub(context, true),
                        ),
                        const SizedBox(height: 16),
                        _RichAgeCard(
                          title: 'Junior Explorers',
                          ageLabel: '6 – 10 Years',
                          description:
                          'Quizzes, maths, spelling, science & puzzles',
                          topColor: const Color(0xFF90E0EF),
                          bottomColor: const Color(0xFF38BDF8),
                          borderColor: const Color(0xFF2563EB),
                          shadowColor: const Color(0xFF0284C7),
                          badgeColor: const Color(0xFF1D4ED8),
                          heroIcon: Icons.science_rounded,
                          heroGradient: const [
                            Color(0xFF60A5FA),
                            Color(0xFF2563EB),
                          ],
                          onTap: () => _openAgeHub(context, false),
                        ),
                        const SizedBox(height: 18),
                        _3DActionButton(
                          icon: Icons.family_restroom_rounded,
                          label: 'PARENTS ZONE  •  ASK AI ASSISTANT',
                          gradientColors: const [
                            Colors.white,
                            Color(0xFFF3E8FF),
                          ],
                          foregroundColor: const Color(0xFF1E1B4B),
                          shadowColor: const Color(0xFF15803D),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const ParentChatbotScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          '⭐ Every day is a new adventure! ⭐',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _QuitCircleButton3D extends StatefulWidget {
  final VoidCallback onTap;

  const _QuitCircleButton3D({required this.onTap});

  @override
  State<_QuitCircleButton3D> createState() => _QuitCircleButton3DState();
}

class _QuitCircleButton3DState extends State<_QuitCircleButton3D> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    const lip = 5.0;
    final topOffset = _pressed ? lip - 1.5 : 0.0;
    final activeLip = _pressed ? 1.5 : lip;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 85),
        margin: EdgeInsets.only(top: topOffset),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF758F),
              Color(0xFFE11D48),
            ],
          ),
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF881337),
              offset: Offset(0, activeLip),
              blurRadius: 0,
            ),
            const BoxShadow(
              color: Color(0x330F172A),
              offset: Offset(0, 7),
              blurRadius: 12,
            ),
          ],
        ),
        child: const Icon(
          Icons.logout_rounded,
          color: Colors.white,
          size: 21,
        ),
      ),
    );
  }
}

// 3. ACTIVITY HUB SCREEN
class ActivityHubScreen extends StatefulWidget {
  final bool isLittleLearners;

  const ActivityHubScreen({
    super.key,
    required this.isLittleLearners,
  });

  @override
  State<ActivityHubScreen> createState() => _ActivityHubScreenState();
}

class _ActivityHubScreenState extends State<ActivityHubScreen>
    with SingleTickerProviderStateMixin {
  int _stars = 10;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  List<GameItem> get _games {
    if (widget.isLittleLearners) {
      return const [
        GameItem(
          title: 'Colour Match',
          subtitle: 'Tap bright colours',
          infoTip: 'Spot the requested colour gem and tap it!',
          icon: Icons.palette_rounded,
          colors: [Color(0xFFFB7185), Color(0xFFE11D48)],
          mode: GameMode.colour,
        ),
        GameItem(
          title: 'Shape Fun',
          subtitle: 'Discover shapes',
          infoTip: 'Find circles, stars, squares & hearts.',
          icon: Icons.category_rounded,
          colors: [Color(0xFF38BDF8), Color(0xFF0284C7)],
          mode: GameMode.shape,
        ),
        GameItem(
          title: 'Animal World',
          subtitle: 'Meet cute animals',
          infoTip: 'Listen to the animal sound and pick the friend.',
          icon: Icons.pets_rounded,
          colors: [Color(0xFFFBBF24), Color(0xFFD97706)],
          mode: GameMode.animal,
        ),
        GameItem(
          title: 'Counting 1–10',
          subtitle: 'Count and learn',
          infoTip: 'Count the glowing stars and tap the right number.',
          icon: Icons.looks_one_rounded,
          colors: [Color(0xFF34D399), Color(0xFF059669)],
          mode: GameMode.counting,
        ),
        GameItem(
          title: 'Drawing Pad',
          subtitle: 'Create your art',
          infoTip: 'Paint freely with 3D brushes & bright colours.',
          icon: Icons.brush_rounded,
          colors: [Color(0xFFA78BFA), Color(0xFF7C3AED)],
          mode: GameMode.drawing,
        ),
        GameItem(
          title: 'Pair Match',
          subtitle: 'Find matching pairs',
          infoTip: 'Match the sky, nature & energy icons.',
          icon: Icons.grid_view_rounded,
          colors: [Color(0xFF2DD4BF), Color(0xFF0D9488)],
          mode: GameMode.pair,
        ),
      ];
    }

    return const [
      GameItem(
        title: 'Maths Challenge',
        subtitle: 'Brain power!',
        infoTip: 'Solve fun sums with changing numbers every round!',
        icon: Icons.calculate_rounded,
        colors: [Color(0xFF38BDF8), Color(0xFF2563EB)],
        mode: GameMode.maths,
      ),
      GameItem(
        title: 'Word & Spelling',
        subtitle: 'Build new words',
        infoTip: 'Complete different words across every round!',
        icon: Icons.spellcheck_rounded,
        colors: [Color(0xFFFBBF24), Color(0xFFEA580C)],
        mode: GameMode.spelling,
      ),
      GameItem(
        title: 'Smart Quiz',
        subtitle: 'Show what you know',
        infoTip: 'New trivia questions every round!',
        icon: Icons.quiz_rounded,
        colors: [Color(0xFFC084FC), Color(0xFF7E22CE)],
        mode: GameMode.quiz,
      ),
      GameItem(
        title: 'Science Lab',
        subtitle: 'Explore the world',
        infoTip: 'Discover space, water, plants & light!',
        icon: Icons.public_rounded,
        colors: [Color(0xFF34D399), Color(0xFF047857)],
        mode: GameMode.science,
      ),
      GameItem(
        title: 'Logic Puzzles',
        subtitle: 'Think and solve',
        infoTip: 'Crack fresh number & logic patterns every round!',
        icon: Icons.extension_rounded,
        colors: [Color(0xFFFB7185), Color(0xFFBE123C)],
        mode: GameMode.puzzle,
      ),
      GameItem(
        title: 'Eco Hero',
        subtitle: 'Save our planet',
        infoTip: 'Smart green choices for a cleaner Earth!',
        icon: Icons.eco_rounded,
        colors: [Color(0xFF4ADE80), Color(0xFF15803D)],
        mode: GameMode.eco,
      ),
    ];
  }

  Future<void> _launchGame(GameItem item) async {
    final earned = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => PlayableActivityScreen(item: item),
      ),
    );

    if (earned != null && earned > 0 && mounted) {
      setState(() {
        _stars += earned;
      });
    }
  }

  Future<void> _openLearningVideos() async {
    final earned = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => KidsVideosScreen(
          isLittleLearners: widget.isLittleLearners,
        ),
      ),
    );

    if (earned != null && earned > 0 && mounted) {
      setState(() {
        _stars += earned;
      });
    }
  }

  Future<void> _openDailyTasks() async {
    final earned = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => DailyTaskChallengeScreen(
          isLittleLearners: widget.isLittleLearners,
        ),
      ),
    );

    if (earned != null && earned > 0 && mounted) {
      setState(() {
        _stars += earned;
      });
    }
  }

  Future<void> _openHomework() async {
    final earned = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => HomeworkScreen(
          isLittleLearners: widget.isLittleLearners,
        ),
      ),
    );

    if (earned != null && earned > 0 && mounted) {
      setState(() {
        _stars += earned;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLittle = widget.isLittleLearners;
    final heading = isLittle ? 'Little Learners' : 'Junior Explorers';
    final subtitle = isLittle
        ? '1–5 YEARS  •  PLAY & LEARN'
        : '6–10 YEARS  •  EXPLORE & GROW';

    return Scaffold(
      body: Mindora3DBackground(
        theme: isLittle ? MindoraBgTheme.little : MindoraBgTheme.junior,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _GlossyCircleButton(
                          icon: Icons.arrow_back_rounded,
                          color: const Color(0xFF4C1D95),
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                heading,
                                maxLines: 1,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w900,
                                  shadows: [
                                    Shadow(
                                      color: Color(0x550F172A),
                                      offset: Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                subtitle,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 10,
                                  letterSpacing: 1.1,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _StarCounter(stars: _stars),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFFFBF0),
                            Color(0xFFFFE4F1),
                            Color(0xFFE0F2FE),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFF3B0764),
                            offset: Offset(0, 8),
                            blurRadius: 0,
                          ),
                          BoxShadow(
                            color: Color(0x330F172A),
                            blurRadius: 18,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 11,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Colors.white,
                                            Color(0xFFF3E8FF),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: const Color(0xFFD8B4FE),
                                        ),
                                      ),
                                      child: const Text(
                                        'YOUR 3D FUN ZONE',
                                        style: TextStyle(
                                          color: Color(0xFF6D28D9),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      isLittle
                                          ? 'READY, SET, PLAY!'
                                          : 'LET’S CHALLENGE YOUR BRAIN!',
                                      style: const TextStyle(
                                        color: Color(0xFF2E1065),
                                        fontSize: 19,
                                        height: 1.15,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Text(
                                      isLittle
                                          ? 'Little games. Big discoveries!'
                                          : 'Think smart. Have fun. Shine bright!',
                                      style: const TextStyle(
                                        color: Color(0xFF5B467A),
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              AnimatedBuilder(
                                animation: _pulseController,
                                builder: (context, child) {
                                  final t = _pulseController.value * 2 * math.pi;
                                  final dy = math.sin(t) * 5;
                                  final rot = math.cos(t) * 0.06;
                                  return Transform.translate(
                                    offset: Offset(0, dy),
                                    child: Transform.rotate(
                                      angle: rot,
                                      child: child,
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 94,
                                  height: 94,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFFFFFFFF),
                                        Color(0xFFFFE4F1),
                                        Color(0xFFE0E7FF),
                                      ],
                                    ),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0xFF6D28D9),
                                        offset: Offset(0, 6),
                                        blurRadius: 0,
                                      ),
                                      BoxShadow(
                                        color: Color(0x387C3AED),
                                        blurRadius: 16,
                                        offset: Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      isLittle ? '🧒🏻🐼' : '🚀🏆',
                                      style: const TextStyle(fontSize: 38),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          _3DActionButton(
                            icon: Icons.play_circle_fill_rounded,
                            label: isLittle
                                ? 'LEARNING VIDEOS (1–5 YRS)'
                                : 'LEARNING VIDEOS (6–10 YRS)',
                            gradientColors: const [
                              Color(0xFFFFE66D),
                              Color(0xFFFFB703),
                            ],
                            foregroundColor: const Color(0xFF1E1B4B),
                            shadowColor: const Color(0xFFB45309),
                            onTap: _openLearningVideos,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _3DActionButton(
                      icon: Icons.task_alt_rounded,
                      label: 'DAILY TASK CHALLENGE',
                      gradientColors: const [
                        Color(0xFF7C3AED),
                        Color(0xFF4C1D95),
                      ],
                      foregroundColor: Colors.white,
                      shadowColor: const Color(0xFF2E1065),
                      onTap: _openDailyTasks,
                    ),
                    const SizedBox(height: 12),
                    _3DActionButton(
                      icon: Icons.camera_alt_rounded,
                      label: 'HOMEWORK PHOTO CHECK',
                      gradientColors: const [
                        Color(0xFF10B981),
                        Color(0xFF047857),
                      ],
                      foregroundColor: Colors.white,
                      shadowColor: const Color(0xFF064E3B),
                      onTap: _openHomework,
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Choose Your Game',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              shadows: [
                                Shadow(
                                  color: Color(0x550F172A),
                                  offset: Offset(0, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.24),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                          child: Text(
                            '${_games.length} GAMES',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _games.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 13,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.88,
                      ),
                      itemBuilder: (context, index) {
                        final game = _games[index];
                        return _CompactGameTile(
                          item: game,
                          onTap: () => _launchGame(game),
                        );
                      },
                    ),
                    const SizedBox(height: 22),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Text(
                          '⭐ Every game makes you smarter! ⭐',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 4. PLAYABLE ACTIVITY SCREEN WITH 3D TILES, SHAKE & CELEBRATION BURST

class PlayableActivityScreen extends StatefulWidget {
  final GameItem item;

  const PlayableActivityScreen({
    super.key,
    required this.item,
  });

  @override
  State<PlayableActivityScreen> createState() => _PlayableActivityScreenState();
}

class _PlayableActivityScreenState extends State<PlayableActivityScreen>
    with SingleTickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late final AnimationController _feedbackAnimController;

  bool _soundEnabled = true;
  int _earnedStars = 0;
  int _round = 1;
  int _correctAnswers = 0;
  bool _solved = false;
  bool _finished = false;

  String _feedback = 'Choose the correct answer!';
  bool _wrongAnswer = false;

  final _random = math.Random();

  late final NoRepeatDeck<VisualOption> _colourDeck;
  late final NoRepeatDeck<VisualOption> _shapeDeck;
  late final NoRepeatDeck<AnimalEntry> _animalDeck;
  late final NoRepeatDeck<VisualOption> _pairDeck;
  late final NoRepeatDeck<int> _countingDeck;
  late final NoRepeatDeck<QuizQuestion> _quizDeck;
  final Set<String> _usedMathPrompts = {};

  late VisualOption _currentColour;
  List<VisualOption> _colourChoices = [];

  late VisualOption _currentShape;
  List<VisualOption> _shapeChoices = [];

  late AnimalEntry _currentAnimal;
  List<AnimalEntry> _animalChoices = [];

  late VisualOption _currentPair;
  List<VisualOption> _pairChoices = [];

  int _starCount = 3;
  List<int> _countOptions = [];

  String _mathPrompt = '4 + 5 = ?';
  int _mathAnswer = 9;
  List<int> _mathChoices = [];

  late QuizQuestion _currentQuiz;

  final List<_DrawingStroke> _drawingStrokes = [];
  Color _selectedPaint = const Color(0xFFFF5252);
  double _brushSize = 8;
  bool _isEraser = false;

  Color get _accent => widget.item.colors.first;

  Future<void> _playAnimalSound(String? soundAsset) async {
    if (!_soundEnabled) return;
    final path = soundAsset?.trim();
    if (path == null || path.isEmpty) return;
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint('Sound play error for "$path": $e');
    }
  }

  Future<void> _toggleSound() async {
    final nextState = !_soundEnabled;
    setState(() {
      _soundEnabled = nextState;
    });
    if (!nextState) {
      await _audioPlayer.stop();
    } else if (widget.item.mode == GameMode.animal && !_finished) {
      await _playAnimalSound(_currentAnimal.soundAsset);
    }
  }
  Widget _buildAnimalSoundControls() {
    if (widget.item.mode != GameMode.animal) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Material(
            color: _soundEnabled
                ? const Color(0xFFDCFCE7)
                : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: _toggleSound,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _soundEnabled
                          ? Icons.volume_up_rounded
                          : Icons.volume_off_rounded,
                      size: 19,
                      color: _soundEnabled
                          ? const Color(0xFF15803D)
                          : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _soundEnabled ? 'SOUND ON' : 'SOUND OFF',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.6,
                        color: _soundEnabled
                            ? const Color(0xFF15803D)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Material(
            color: const Color(0xFFFEF3C7),
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: _soundEnabled
                  ? () => _playAnimalSound(_currentAnimal.soundAsset)
                  : null,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.replay_rounded,
                      size: 18,
                      color: _soundEnabled
                          ? const Color(0xFFB45309)
                          : const Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'PLAY',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                        color: _soundEnabled
                            ? const Color(0xFFB45309)
                            : const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _feedbackAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );

    _colourDeck = NoRepeatDeck(GameContentBank.colours, _random);
    _shapeDeck = NoRepeatDeck(GameContentBank.shapes, _random);
    _animalDeck = NoRepeatDeck(GameContentBank.animals, _random);
    _pairDeck = NoRepeatDeck(GameContentBank.pairItems, _random);
    _countingDeck = NoRepeatDeck([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], _random);

    final bank = GameContentBank.questionBanks[widget.item.mode] ??
        GameContentBank.questionBanks[GameMode.quiz]!;
    _quizDeck = NoRepeatDeck(bank, _random);

    _setupRound();
  }

  @override
  void dispose() {
    _feedbackAnimController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  List<T> _buildFourChoices<T>(List<T> pool, T target) {
    final others = pool.where((e) => e != target).toList()..shuffle(_random);
    return [target, ...others.take(3)]..shuffle(_random);
  }

  void _setupRound() {
    _solved = false;
    _wrongAnswer = false;
    _finished = false;
    _feedback = 'Choose the correct answer!';
    _feedbackAnimController.reset();

    switch (widget.item.mode) {
      case GameMode.colour:
        _currentColour = _colourDeck.next();
        _colourChoices = _buildFourChoices(
          GameContentBank.colours,
          _currentColour,
        );
        break;

      case GameMode.shape:
        _currentShape = _shapeDeck.next();
        _shapeChoices = _buildFourChoices(
          GameContentBank.shapes,
          _currentShape,
        );
        break;

      case GameMode.counting:
        _starCount = _countingDeck.next();
        final options = <int>{_starCount};
        while (options.length < 4) {
          options.add(_random.nextInt(10) + 1);
        }
        _countOptions = options.toList()..shuffle(_random);
        break;

      case GameMode.animal:
        _currentAnimal = _animalDeck.next();
        _animalChoices = _buildFourChoices(
          GameContentBank.animals,
          _currentAnimal,
        );
        _playAnimalSound(_currentAnimal.soundAsset);
        break;

      case GameMode.drawing:
        _drawingStrokes.clear();
        _selectedPaint = const Color(0xFFFF5252);
        _brushSize = 8;
        _isEraser = false;
        _feedback = 'Pick a colour and create your artwork!';
        break;

      case GameMode.pair:
        _currentPair = _pairDeck.next();
        _pairChoices = _buildFourChoices(
          GameContentBank.pairItems,
          _currentPair,
        );
        break;

      case GameMode.maths:
        _generateUniqueMathRound();
        break;

      case GameMode.spelling:
      case GameMode.quiz:
      case GameMode.science:
      case GameMode.puzzle:
      case GameMode.eco:
        _currentQuiz = _quizDeck.next();
        break;
    }
  }

  void _generateUniqueMathRound() {
    for (int attempt = 0; attempt < 25; attempt++) {
      final opType = _random.nextInt(3);
      late String prompt;
      late int ans;

      if (opType == 0) {
        final a = _random.nextInt(25) + 3;
        final b = _random.nextInt(25) + 2;
        ans = a + b;
        prompt = '$a + $b = ?';
      } else if (opType == 1) {
        final a = _random.nextInt(25) + 10;
        final b = _random.nextInt(a - 1) + 1;
        ans = a - b;
        prompt = '$a - $b = ?';
      } else {
        final a = _random.nextInt(9) + 2;
        final b = _random.nextInt(9) + 2;
        ans = a * b;
        prompt = '$a × $b = ?';
      }

      if (!_usedMathPrompts.contains(prompt) || attempt == 24) {
        _usedMathPrompts.add(prompt);
        _mathPrompt = prompt;
        _mathAnswer = ans;
        break;
      }
    }

    final options = <int>{_mathAnswer};
    while (options.length < 4) {
      final delta = _random.nextInt(11) - 5;
      final candidate = (_mathAnswer + delta).clamp(0, 120);
      options.add(candidate);
    }
    _mathChoices = options.toList()..shuffle(_random);
  }

  void _answer(bool correct) {
    if (_solved) return;

    setState(() {
      if (correct) {
        _solved = true;
        _correctAnswers++;
        _earnedStars += 10;
        _feedback = 'Amazing! You earned 10 stars!';
        _wrongAnswer = false;
        _feedbackAnimController.forward(from: 0.0);
      } else {
        _feedback = 'Almost! Try another answer!';
        _wrongAnswer = true;
        _feedbackAnimController.forward(from: 0.0);
      }
    });
  }

  void _nextRound() {
    if (!_solved) return;

    if (_round >= 10) {
      setState(() {
        _finished = true;
      });
      return;
    }

    setState(() {
      _round++;
      _setupRound();
    });
  }

  String get _prompt {
    switch (widget.item.mode) {
      case GameMode.colour:
        return 'Find the ${_currentColour.label} gem!';
      case GameMode.shape:
        return 'Find the ${_currentShape.label}!';
      case GameMode.counting:
        return 'How many stars do you see?';
      case GameMode.animal:
        return _currentAnimal.soundText;
      case GameMode.drawing:
        return 'Create your own colourful artwork!';
      case GameMode.pair:
        return 'Find the ${_currentPair.label}!';
      case GameMode.maths:
        return _mathPrompt;
      case GameMode.spelling:
      case GameMode.quiz:
      case GameMode.science:
      case GameMode.puzzle:
      case GameMode.eco:
        return _currentQuiz.prompt;
    }
  }

  Widget _answerTile({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return _AnimatedGameTile(
      key: ValueKey('$_round-$label'),
      label: label,
      icon: icon,
      color: color,
      onTap: onTap,
    );
  }

  void _startDrawing(Offset position) {
    if (_solved) return;

    setState(() {
      _drawingStrokes.add(
        _DrawingStroke(
          points: [position],
          color: _isEraser ? Colors.white : _selectedPaint,
          width: _brushSize,
        ),
      );
    });
  }

  void _continueDrawing(Offset position) {
    if (_solved || _drawingStrokes.isEmpty) return;

    setState(() {
      _drawingStrokes.last.points.add(position);
    });
  }

  void _undoDrawing() {
    if (_solved || _drawingStrokes.isEmpty) return;
    setState(() => _drawingStrokes.removeLast());
  }

  void _clearDrawing() {
    if (_solved) return;
    setState(() => _drawingStrokes.clear());
  }

  void _finishDrawing() {
    if (_solved || _drawingStrokes.isEmpty) return;
    setState(() {
      _solved = true;
      _correctAnswers++;
      _earnedStars += 10;
      _feedback = 'Amazing artwork! You earned 10 stars!';
      _wrongAnswer = false;
      _feedbackAnimController.forward(from: 0.0);
    });
  }

  Widget _drawingToolButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool active = false,
  }) {
    return Material(
      color: active ? const Color(0xFF7651D6) : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 10,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: active ? Colors.white : const Color(0xFF6245A5),
                size: 21,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: active ? Colors.white : const Color(0xFF6245A5),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawingPad() {
    const paintColors = [
      Color(0xFFFF5252),
      Color(0xFF448AFF),
      Color(0xFFFFC928),
      Color(0xFF20C878),
      Color(0xFF9B65E8),
      Color(0xFFFF70B5),
      Color(0xFF263238),
      Color(0xFFFF8A36),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'PICK YOUR COLOUR',
          style: TextStyle(
            color: Color(0xFF60468F),
            fontWeight: FontWeight.w900,
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: paintColors.map((color) {
            final selected = _selectedPaint == color && !_isEraser;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedPaint = color;
                  _isEraser = false;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: selected ? 43 : 35,
                height: selected ? 43 : 35,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: selected ? 4 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.35),
                      blurRadius: selected ? 10 : 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: selected
                    ? const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 21,
                )
                    : null,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _drawingToolButton(
              icon: Icons.undo_rounded,
              label: 'UNDO',
              onTap: _undoDrawing,
            ),
            _drawingToolButton(
              icon: Icons.auto_fix_high_rounded,
              label: 'ERASER',
              active: _isEraser,
              onTap: () {
                setState(() {
                  _isEraser = !_isEraser;
                });
              },
            ),
            _drawingToolButton(
              icon: Icons.delete_outline_rounded,
              label: 'CLEAR',
              onTap: _clearDrawing,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.brush_rounded,
                color: Color(0xFF7651D6),
              ),
              const SizedBox(width: 9),
              const Text(
                'Brush',
                style: TextStyle(
                  color: Color(0xFF60468F),
                  fontWeight: FontWeight.w800,
                ),
              ),
              Expanded(
                child: Slider(
                  value: _brushSize,
                  min: 3,
                  max: 22,
                  activeColor: const Color(0xFF7651D6),
                  onChanged: (value) {
                    setState(() {
                      _brushSize = value;
                      _isEraser = false;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(23),
            border: Border.all(
              color: const Color(0xFFB99BFF),
              width: 3,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x334B2D83),
                offset: Offset(0, 5),
                blurRadius: 0,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanStart: (details) => _startDrawing(details.localPosition),
              onPanUpdate: (details) => _continueDrawing(details.localPosition),
              child: CustomPaint(
                painter: _DrawingPainter(strokes: _drawingStrokes),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          '✏️ Touch and move your finger to draw!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF65558B),
            fontWeight: FontWeight.w800,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: double.infinity,
          height: 49,
          child: ElevatedButton.icon(
            onPressed: _solved ? null : _finishDrawing,
            icon: const Icon(Icons.emoji_events_rounded),
            label: const Text(
              'FINISH MY ARTWORK',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFA936),
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGame() {
    switch (widget.item.mode) {
      case GameMode.colour:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 18,
          runSpacing: 18,
          children: _colourChoices.map((c) {
            return _answerTile(
              label: c.label,
              icon: c.icon,
              color: c.color,
              onTap: () => _answer(c == _currentColour),
            );
          }).toList(),
        );

      case GameMode.shape:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: _shapeChoices.map((s) {
            return _answerTile(
              label: s.label,
              icon: s.icon,
              color: s.color,
              onTap: () => _answer(s == _currentShape),
            );
          }).toList(),
        );

      case GameMode.counting:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 5,
              runSpacing: 5,
              children: List.generate(
                _starCount,
                    (_) => const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFFFB928),
                  size: 38,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: _countOptions.map((n) {
                return _answerTile(
                  label: '$n',
                  icon: Icons.star_rounded,
                  color: const Color(0xFF25B989),
                  onTap: () => _answer(n == _starCount),
                );
              }).toList(),
            ),
          ],
        );

      case GameMode.animal:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: _animalChoices.map((animal) {
            return _answerTile(
              label: animal.name,
              icon: animal.icon,
              color: animal.color,
              onTap: () => _answer(animal == _currentAnimal),
            );
          }).toList(),
        );

      case GameMode.drawing:
        return _buildDrawingPad();

      case GameMode.pair:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: _pairChoices.map((p) {
            return _answerTile(
              label: p.label,
              icon: p.icon,
              color: p.color,
              onTap: () => _answer(p == _currentPair),
            );
          }).toList(),
        );

      case GameMode.maths:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: _mathChoices.map((n) {
            return _answerTile(
              label: '$n',
              icon: Icons.calculate_rounded,
              color: const Color(0xFF438AEF),
              onTap: () => _answer(n == _mathAnswer),
            );
          }).toList(),
        );

      case GameMode.spelling:
      case GameMode.quiz:
      case GameMode.science:
      case GameMode.puzzle:
      case GameMode.eco:
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: List.generate(_currentQuiz.options.length, (i) {
            return _answerTile(
              label: _currentQuiz.options[i],
              icon: Icons.auto_awesome_rounded,
              color: const [
                Color(0xFF8A6AE8),
                Color(0xFF25B99A),
                Color(0xFFEF9A45),
                Color(0xFF4E9DE8),
              ][i % 4],
              onTap: () => _answer(i == _currentQuiz.correctIndex),
            );
          }),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7560D9),
      body: Stack(
        children: [
          Mindora3DBackground(
            theme: widget.item.mode == GameMode.colour ||
                widget.item.mode == GameMode.shape ||
                widget.item.mode == GameMode.counting ||
                widget.item.mode == GameMode.animal ||
                widget.item.mode == GameMode.drawing ||
                widget.item.mode == GameMode.pair
                ? MindoraBgTheme.little
                : MindoraBgTheme.junior,
            child: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: _finished
                        ? _buildResult()
                        : Column(
                      children: [
                        Row(
                          children: [
                            _GameRoundButton(
                              icon: Icons.arrow_back_rounded,
                              onTap: () => Navigator.pop(
                                context,
                                _earnedStars,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                widget.item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            _StarCounter(stars: _earnedStars),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Container(
                          padding: const EdgeInsets.all(17),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Colors.white,
                                Color(0xFFF3EEFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(27),
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x55402B88),
                                offset: Offset(0, 7),
                                blurRadius: 0,
                              ),
                              BoxShadow(
                                color: Color(0x24000000),
                                blurRadius: 14,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.auto_awesome,
                                    color: _accent,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 7),
                                  const Text(
                                    'YOUR 3D CHALLENGE',
                                    style: TextStyle(
                                      color: Color(0xFF8065C4),
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              _buildAnimalSoundControls(),
                              const SizedBox(height: 12),
                              AnimatedSwitcher(
                                duration:
                                const Duration(milliseconds: 240),
                                child: Text(
                                  _prompt,
                                  key: ValueKey('$_round-$_prompt'),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF282044),
                                    fontWeight: FontWeight.w900,
                                    fontSize: 22,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 13),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: LinearProgressIndicator(
                                  value: _round / 10,
                                  minHeight: 10,
                                  backgroundColor: const Color(0xFFE5DDF7),
                                  valueColor:
                                  AlwaysStoppedAnimation(_accent),
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                'ROUND $_round OF 10  •  SCORE $_correctAnswers',
                                style: const TextStyle(
                                  color: Color(0xFF8A7BA9),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 10,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 13),
                        Expanded(
                          child: Center(
                            child: SingleChildScrollView(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color:
                                  Colors.white.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(27),
                                  border: Border.all(
                                    color: Colors.white
                                        .withValues(alpha: 0.5),
                                    width: 2,
                                  ),
                                ),
                                child: _buildGame(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        AnimatedBuilder(
                          animation: _feedbackAnimController,
                          builder: (context, child) {
                            final v = _feedbackAnimController.value;
                            final dx = _wrongAnswer
                                ? math.sin(v * math.pi * 6) *
                                8 *
                                (1 - v)
                                : 0.0;
                            final pop = _solved
                                ? 1.0 + math.sin(v * math.pi) * 0.06
                                : 1.0;
                            return Transform.translate(
                              offset: Offset(dx, 0),
                              child: Transform.scale(
                                scale: pop,
                                child: child,
                              ),
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 11,
                            ),
                            decoration: BoxDecoration(
                              color: _solved
                                  ? const Color(0xFFD8FBE8)
                                  : _wrongAnswer
                                  ? const Color(0xFFFFE3E3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x26000000),
                                  offset: Offset(0, 4),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Text(
                              _feedback,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _solved
                                    ? const Color(0xFF16834D)
                                    : _wrongAnswer
                                    ? const Color(0xFFB83232)
                                    : const Color(0xFF68568E),
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _GameNextButton(
                          label: _solved
                              ? 'NEXT ROUND  →'
                              : 'ANSWER TO CONTINUE',
                          enabled: _solved,
                          onTap: _nextRound,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (_solved && !_finished)
            IgnorePointer(
              child: AnimatedBuilder(
                animation: _feedbackAnimController,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _StarBurstPainter(
                      progress: _feedbackAnimController.value,
                    ),
                    child: const SizedBox.expand(),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(
              color: Color(0x55402B88),
              offset: Offset(0, 8),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xFFFFB928),
              size: 85,
            ),
            const SizedBox(height: 14),
            const Text(
              'YOU DID IT!',
              style: TextStyle(
                color: Color(0xFF39266E),
                fontSize: 29,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You solved $_correctAnswers of 10 rounds!',
              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '⭐ $_earnedStars Stars',
              style: const TextStyle(
                color: Color(0xFFE69B12),
                fontSize: 25,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 24),
            _GameNextButton(
              label: 'BACK TO ACTIVITIES',
              enabled: true,
              onTap: () => Navigator.pop(context, _earnedStars),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarBurstPainter extends CustomPainter {
  final double progress;

  _StarBurstPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;

    final center = Offset(size.width * 0.5, size.height * 0.48);
    final opacity = (1.0 - progress).clamp(0.0, 1.0);
    const count = 14;

    for (int i = 0; i < count; i++) {
      final angle = (i / count) * 2 * math.pi;
      final distance = 35 + progress * 155;
      final pos = Offset(
        center.dx + math.cos(angle) * distance,
        center.dy + math.sin(angle) * distance - progress * 24,
      );

      final paint = Paint()
        ..color = const Color(0xFFFFD426).withValues(alpha: opacity);
      canvas.drawCircle(
        pos,
        (7 * (1.0 - progress * 0.5)).clamp(2.0, 7.0),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarBurstPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _AnimatedGameTile extends StatefulWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _AnimatedGameTile({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_AnimatedGameTile> createState() => _AnimatedGameTileState();
}

class _AnimatedGameTileState extends State<_AnimatedGameTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.85, end: 1.0),
      duration: const Duration(milliseconds: 420),
      curve: Curves.elasticOut,
      builder: (context, entranceScale, child) {
        final pressScale = _pressed ? 0.94 : 1.0;
        final tiltX = _pressed ? 0.08 : 0.0;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0014)
            ..scaleByDouble(
              entranceScale * pressScale,
              entranceScale * pressScale,
              1.0,
              1.0,
            )
            ..rotateX(tiltX),
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: Container(
          width: 134,
          constraints: const BoxConstraints(minHeight: 125),
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(widget.color, Colors.white, 0.28)!,
                widget.color,
                Color.lerp(widget.color, Colors.black, 0.14)!,
              ],
            ),
            borderRadius: BorderRadius.circular(23),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: Color.lerp(widget.color, Colors.black, 0.35)!
                    .withValues(alpha: 0.75),
                offset: Offset(0, _pressed ? 2 : 7),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                offset: const Offset(0, 10),
                blurRadius: 14,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: 0.42),
                      Colors.white.withValues(alpha: 0.14),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.9),
                    width: 2,
                  ),
                ),
                child: Icon(
                  widget.icon,
                  color: Colors.white,
                  size: 37,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                      color: Color(0x66000000),
                      offset: Offset(0, 2),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _3DActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final List<Color> gradientColors;
  final Color foregroundColor;
  final Color shadowColor;
  final VoidCallback onTap;

  const _3DActionButton({
    required this.icon,
    required this.label,
    required this.gradientColors,
    required this.foregroundColor,
    required this.shadowColor,
    required this.onTap,
  });

  @override
  State<_3DActionButton> createState() => _3DActionButtonState();
}

class _3DActionButtonState extends State<_3DActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final topHighlight =
    Color.lerp(widget.gradientColors.first, Colors.white, 0.25)!;
    final mainColor = widget.gradientColors.first;
    final darkColor = widget.gradientColors.last;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 110),
        width: double.infinity,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0014)
          ..scaleByDouble(
            _pressed ? 0.97 : 1.0,
            _pressed ? 0.97 : 1.0,
            1.0,
            1.0,
          )
          ..rotateX(_pressed ? 0.05 : 0.0),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [topHighlight, mainColor, darkColor],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white, width: 2.5),
          boxShadow: [
            BoxShadow(
              color: widget.shadowColor,
              offset: Offset(0, _pressed ? 2 : 6),
              blurRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              offset: const Offset(0, 9),
              blurRadius: 14,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, color: widget.foregroundColor, size: 23),
            const SizedBox(width: 9),
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: widget.foregroundColor,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BouncyBadge extends StatelessWidget {
  final AnimationController controller;
  final Widget child;

  const _BouncyBadge({required this.controller, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final dy = math.sin(controller.value * 2 * math.pi + 1.1) * 4;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: child,
    );
  }
}

class _GameRoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GameRoundButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 45,
          height: 45,
          child: Icon(
            icon,
            color: const Color(0xFF6346B9),
            size: 25,
          ),
        ),
      ),
    );
  }
}

class _StarCounter extends StatelessWidget {
  final int stars;

  const _StarCounter({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFF1A8),
            Color(0xFFFFC43D),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x553D287E),
            offset: Offset(0, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.star_rounded,
            color: Color(0xFFE18A00),
            size: 20,
          ),
          const SizedBox(width: 4),
          Text(
            '$stars',
            style: const TextStyle(
              color: Color(0xFF70420B),
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _GameNextButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  const _GameNextButton({
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled ? 1 : 0.55,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: double.infinity,
            height: 55,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: enabled
                    ? const [
                  Color(0xFFFFB83F),
                  Color(0xFFFF8C42),
                ]
                    : const [
                  Color(0xFF9B8DBE),
                  Color(0xFF8272AA),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2.5),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x553D287E),
                  offset: Offset(0, 5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.7,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RichAgeCard extends StatefulWidget {
  final String title;
  final String ageLabel;
  final String description;
  final Color topColor;
  final Color bottomColor;
  final Color borderColor;
  final Color shadowColor;
  final Color badgeColor;
  final IconData heroIcon;
  final List<Color> heroGradient;
  final VoidCallback onTap;

  const _RichAgeCard({
    required this.title,
    required this.ageLabel,
    required this.description,
    required this.topColor,
    required this.bottomColor,
    required this.borderColor,
    required this.shadowColor,
    required this.badgeColor,
    required this.heroIcon,
    required this.heroGradient,
    required this.onTap,
  });

  @override
  State<_RichAgeCard> createState() => _RichAgeCardState();
}

class _RichAgeCardState extends State<_RichAgeCard> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 110),
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0013)
          ..scaleByDouble(
            _pressed ? 0.97 : 1.0,
            _pressed ? 0.97 : 1.0,
            1.0,
            1.0,
          ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                widget.topColor,
                widget.bottomColor,
              ],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white,
              width: 3.5,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor,
                blurRadius: 0,
                offset: Offset(0, _pressed ? 2.5 : 6.5),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: 14,
                offset: const Offset(0, 9),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: widget.heroGradient,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: Colors.white,
                    width: 2.5,
                  ),
                ),
                child: Icon(
                  widget.heroIcon,
                  color: Colors.white,
                  size: 46,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 19.5,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1E1B4B),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: widget.badgeColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        widget.ageLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      widget.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 12,
                        height: 1.25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF4C1D95),
                  size: 26,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactGameTile extends StatefulWidget {
  final GameItem item;
  final VoidCallback onTap;

  const _CompactGameTile({
    required this.item,
    required this.onTap,
  });

  @override
  State<_CompactGameTile> createState() => _CompactGameTileState();
}

class _CompactGameTileState extends State<_CompactGameTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final mainColor = widget.item.colors.first;
    final darkColor = widget.item.colors.last;
    final lightTint = Color.lerp(mainColor, Colors.white, 0.22)!;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0014)
          ..scaleByDouble(
            _pressed ? 0.96 : 1.0,
            _pressed ? 0.96 : 1.0,
            1.0,
            1.0,
          )
          ..rotateX(_pressed ? 0.06 : 0.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Color(0xFFFDFBFF),
                Color(0xFFF5F3FF),
              ],
            ),
            borderRadius: BorderRadius.circular(27),
            border: Border.all(
              color: Colors.white,
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: darkColor.withValues(alpha: 0.85),
                offset: Offset(0, _pressed ? 2 : 7),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                offset: const Offset(0, 10),
                blurRadius: 15,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [lightTint, mainColor, darkColor],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 26,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.white.withValues(alpha: 0.34),
                                  Colors.white.withValues(alpha: 0.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: -22,
                          right: -16,
                          child: Container(
                            width: 78,
                            height: 78,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.15),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -28,
                          left: -12,
                          child: Container(
                            width: 92,
                            height: 92,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.12),
                            ),
                          ),
                        ),
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white,
                                Color(0xFFF3E8FF),
                              ],
                            ),
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: darkColor.withValues(alpha: 0.45),
                                offset: const Offset(0, 5),
                                blurRadius: 0,
                              ),
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.16),
                                offset: const Offset(0, 6),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.item.icon,
                            size: 39,
                            color: darkColor,
                          ),
                        ),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.white,
                                  Color(0xFFFAF5FF),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x26000000),
                                  offset: Offset(0, 2),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: const Text(
                              '3D FUN!',
                              style: TextStyle(
                                color: Color(0xFF5B21B6),
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                        const Positioned(
                          top: 8,
                          right: 9,
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            color: Colors.white,
                            size: 19,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  widget.item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF1E1B4B),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.item.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [lightTint, mainColor, darkColor],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.7),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: darkColor,
                        offset: const Offset(0, 3.5),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LET’S PLAY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 15,
                      ),
                    ],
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

class _GlossyCircleButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _GlossyCircleButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            color: Colors.white,
            size: 22,
          ),
        ),
      ),
    );
  }
}

class _ComicTitleText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  const _ComicTitleText({
    required this.text,
    required this.fontSize,
    required this.fillColor,
    required this.strokeColor,
    required this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.round
              ..color = strokeColor,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            color: fillColor,
          ),
        ),
      ],
    );
  }
}

class _AnimatedWorldBackground extends StatelessWidget {
  final AnimationController controller;
  final Widget child;

  const _AnimatedWorldBackground({
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF2563EB),
                Color(0xFF6366F1),
                Color(0xFFC4B5FD),
              ],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _AnimatedSceneryPainter(phase: controller.value),
            );
          },
        ),
        child,
      ],
    );
  }
}

class _AnimatedSceneryPainter extends CustomPainter {
  final double phase;

  _AnimatedSceneryPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final angle = phase * 2 * math.pi;

    final starPositions = [
      Offset(size.width * 0.14, size.height * 0.14),
      Offset(size.width * 0.85, size.height * 0.11),
      Offset(size.width * 0.22, size.height * 0.28),
      Offset(size.width * 0.78, size.height * 0.29),
      Offset(size.width * 0.50, size.height * 0.08),
    ];

    for (int i = 0; i < starPositions.length; i++) {
      final twinkle = 0.45 + 0.55 * math.sin(angle + i * 1.3);
      final paint = Paint()
        ..color =
        const Color(0xFFFFF176).withValues(alpha: twinkle.clamp(0.2, 1.0));
      canvas.drawCircle(starPositions[i], 3.2 + twinkle * 1.6, paint);
    }

    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.25);
    final c1x = size.width * 0.18 + math.sin(angle) * 14;
    final c2x = size.width * 0.80 + math.cos(angle) * 14;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(c1x, size.height * 0.20, 68, 22),
        const Radius.circular(14),
      ),
      cloudPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(c2x - 40, size.height * 0.36, 74, 24),
        const Radius.circular(14),
      ),
      cloudPaint,
    );

    final castlePaint = Paint()
      ..color = const Color(0xFF1E3A8A).withValues(alpha: 0.35);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(16, size.height * 0.56, 48, 68),
        const Radius.circular(6),
      ),
      castlePaint,
    );

    final hillPaint = Paint()..color = const Color(0xFF22C55E);
    final path = Path()
      ..moveTo(0, size.height * 0.88)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.80,
        size.width,
        size.height * 0.88,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, hillPaint);
  }

  @override
  bool shouldRepaint(covariant _AnimatedSceneryPainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}

class _Glossy3DHabitatEmblem extends StatelessWidget {
  const _Glossy3DHabitatEmblem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 148,
            height: 148,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4338CA),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 0,
                  offset: const Offset(0, 9),
                ),
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.25),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
              ],
            ),
          ),
          Container(
            width: 142,
            height: 142,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFE66D),
                  Color(0xFFFFA94D),
                  Color(0xFFEC4899),
                  Color(0xFF8B5CF6),
                ],
              ),
              border: Border.all(
                color: Colors.white,
                width: 4,
              ),
            ),
          ),
          Container(
            width: 91,
            height: 91,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFE0E7FF),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 9,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.rocket_launch_rounded,
              color: Color(0xFF7546D8),
              size: 52,
            ),
          ),
          const Positioned(
            top: 15,
            right: 22,
            child: Icon(
              Icons.star_rounded,
              color: Color(0xFFFFF176),
              size: 27,
            ),
          ),
          const Positioned(
            bottom: 20,
            left: 17,
            child: Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 23,
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawingStroke {
  final List<Offset> points;
  final Color color;
  final double width;

  _DrawingStroke({
    required this.points,
    required this.color,
    required this.width,
  });
}

class _DrawingPainter extends CustomPainter {
  final List<_DrawingStroke> strokes;

  _DrawingPainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      if (stroke.points.isEmpty) continue;

      final paint = Paint()
        ..color = stroke.color
        ..strokeWidth = stroke.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      if (stroke.points.length == 1) {
        canvas.drawCircle(
          stroke.points.first,
          stroke.width / 2,
          Paint()
            ..color = stroke.color
            ..style = PaintingStyle.fill,
        );
      } else {
        final path = Path()
          ..moveTo(stroke.points.first.dx, stroke.points.first.dy);
        for (int i = 1; i < stroke.points.length; i++) {
          path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
        }
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) => true;
}