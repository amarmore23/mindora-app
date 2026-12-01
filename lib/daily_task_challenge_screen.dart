import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'game_content_bank.dart';
import 'widgets/mindora_3d_background.dart';

class DailyChallengeTask {
  final String id;
  final String category;
  final String title;
  final String tip;
  final int stars;
  final IconData icon;
  final Color color;

  const DailyChallengeTask({
    required this.id,
    required this.category,
    required this.title,
    required this.tip,
    required this.stars,
    required this.icon,
    required this.color,
  });
}

class DailyTaskChallengeScreen extends StatefulWidget {
  final bool isLittleLearners;

  const DailyTaskChallengeScreen({
    super.key,
    required this.isLittleLearners,
  });

  @override
  State<DailyTaskChallengeScreen> createState() =>
      _DailyTaskChallengeScreenState();
}

class _DailyTaskChallengeScreenState extends State<DailyTaskChallengeScreen>
    with SingleTickerProviderStateMixin {
  final math.Random _random = math.Random();
  late final AnimationController _ambientController;

  late final List<DailyChallengeTask> _pool;
  late final NoRepeatDeck<DailyChallengeTask> _deck;

  String _selectedCategory = 'All';
  List<DailyChallengeTask> _activeSet = [];
  final Set<String> _completedIds = {};
  int _earnedStars = 0;
  int _setRevision = 0;

  static const List<DailyChallengeTask> _littleTasks = [
    DailyChallengeTask(
      id: 'dt_ll_01',
      category: 'Colours',
      title: 'Spot 3 Red Things Around You',
      tip: 'Ghar ya room mein 3 lal cheezein dhoondh kar unka naam bolein.',
      stars: 10,
      icon: Icons.palette_rounded,
      color: Color(0xFFEF4444),
    ),
    DailyChallengeTask(
      id: 'dt_ll_02',
      category: 'Counting',
      title: 'Count 5 Spoons or Toys',
      tip: '5 chamach ya khilone ek line mein rakh kar ungli se gino.',
      stars: 10,
      icon: Icons.looks_5_rounded,
      color: Color(0xFF10B981),
    ),
    DailyChallengeTask(
      id: 'dt_ll_03',
      category: 'Animals',
      title: 'Make 3 Animal Sounds',
      tip: 'Cow (Moo), Dog (Woof) aur Bird (Tweet) ki awaaz nikal kar dikhao.',
      stars: 10,
      icon: Icons.pets_rounded,
      color: Color(0xFFF59E0B),
    ),
    DailyChallengeTask(
      id: 'dt_ll_04',
      category: 'Habits',
      title: 'Put Toys Back in the Basket',
      tip: 'Khelne ke baad apne toys sahi jagah rakh kar room clean karein.',
      stars: 15,
      icon: Icons.cleaning_services_rounded,
      color: Color(0xFF8B5CF6),
    ),
    DailyChallengeTask(
      id: 'dt_ll_05',
      category: 'Colours',
      title: 'Find Something Yellow & Blue',
      tip: 'Ek peeli aur ek neeli cheez chho kar unka rang batayein.',
      stars: 10,
      icon: Icons.color_lens_rounded,
      color: Color(0xFF3B82F6),
    ),
    DailyChallengeTask(
      id: 'dt_ll_06',
      category: 'Shapes',
      title: 'Show a Circle Object at Home',
      tip: 'Plate, clock ya ball jaisi gol cheez dikhayein aur "Circle" bolein.',
      stars: 10,
      icon: Icons.circle_outlined,
      color: Color(0xFFEC4899),
    ),
    DailyChallengeTask(
      id: 'dt_ll_07',
      category: 'Habits',
      title: 'Drink a Full Glass of Water',
      tip: 'Khud se ek glass paani piyein aur mummy/papa ko batayein.',
      stars: 10,
      icon: Icons.water_drop_rounded,
      color: Color(0xFF06B6D4),
    ),
    DailyChallengeTask(
      id: 'dt_ll_08',
      category: 'Move',
      title: 'Hop Like a Frog 5 Times',
      tip: 'Surakshit jagah par 5 baar chhote-chhote frog jumps lagayein.',
      stars: 15,
      icon: Icons.directions_run_rounded,
      color: Color(0xFF16A34A),
    ),
    DailyChallengeTask(
      id: 'dt_ll_09',
      category: 'Counting',
      title: 'Clap 8 Times Slowly',
      tip: '1 se 8 tak ginte hue 8 baar taali bajayein.',
      stars: 10,
      icon: Icons.pan_tool_rounded,
      color: Color(0xFF6366F1),
    ),
    DailyChallengeTask(
      id: 'dt_ll_10',
      category: 'Animals',
      title: 'Walk Like a Slow Elephant',
      tip: 'Haath aage karke elephant trunk banayein aur dhire-dhire chalein.',
      stars: 15,
      icon: Icons.cruelty_free_rounded,
      color: Color(0xFFD97706),
    ),
    DailyChallengeTask(
      id: 'dt_ll_11',
      category: 'Colours',
      title: 'Spot 2 Green Leaves or Plants',
      tip: 'Kisi podhe ya patti ko dekh kar "Green" bolein.',
      stars: 10,
      icon: Icons.eco_rounded,
      color: Color(0xFF059669),
    ),
    DailyChallengeTask(
      id: 'dt_ll_12',
      category: 'Shapes',
      title: 'Point to a Square or Rectangle',
      tip: 'Book, TV ya table ka kinara dekh kar shape pehchanein.',
      stars: 10,
      icon: Icons.crop_square_rounded,
      color: Color(0xFF0284C7),
    ),
    DailyChallengeTask(
      id: 'dt_ll_13',
      category: 'Habits',
      title: 'Say Magic Words: Please & Thank You',
      tip: 'Aaj kisi se cheez lete waqt "Please" aur milne par "Thank you" bolein.',
      stars: 15,
      icon: Icons.favorite_rounded,
      color: Color(0xFFE11D48),
    ),
    DailyChallengeTask(
      id: 'dt_ll_14',
      category: 'Counting',
      title: 'Count Your Fingers on One Hand',
      tip: 'Ek haath ki 1 se 5 tak ungliyan ginkar dikhayein.',
      stars: 10,
      icon: Icons.back_hand_rounded,
      color: Color(0xFF7C3AED),
    ),
    DailyChallengeTask(
      id: 'dt_ll_15',
      category: 'Move',
      title: 'Touch Your Toes & Stretch Tall',
      tip: 'Pehle upar haath uthayein, phir neeche jhuk kar toes chhoone ki koshish karein.',
      stars: 15,
      icon: Icons.self_improvement_rounded,
      color: Color(0xFF0D9488),
    ),
    DailyChallengeTask(
      id: 'dt_ll_16',
      category: 'Animals',
      title: 'Fly Like a Happy Bird',
      tip: 'Dono baahon ko pankh (wings) ki tarah faila kar halka-sa ghoomein.',
      stars: 10,
      icon: Icons.flutter_dash_rounded,
      color: Color(0xFF2563EB),
    ),
    DailyChallengeTask(
      id: 'dt_ll_17',
      category: 'Colours',
      title: 'Find Something Orange',
      tip: 'Santre (orange) ya kisi orange cheez ka naam batayein.',
      stars: 10,
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFEA580C),
    ),
    DailyChallengeTask(
      id: 'dt_ll_18',
      category: 'Habits',
      title: 'Wash Hands Before Eating',
      tip: 'Khane se pehle sabun aur paani se achhi tarah haath dhoyein.',
      stars: 15,
      icon: Icons.wash_rounded,
      color: Color(0xFF0891B2),
    ),
    DailyChallengeTask(
      id: 'dt_ll_19',
      category: 'Counting',
      title: 'Jump 6 Times Like a Bunny',
      tip: 'Dono pair saath rakh kar 6 baar bunny hop karein.',
      stars: 15,
      icon: Icons.star_rounded,
      color: Color(0xFF9333EA),
    ),
    DailyChallengeTask(
      id: 'dt_ll_20',
      category: 'Shapes',
      title: 'Make a Big Smile & Heart Pose',
      tip: 'Aaine (mirror) mein dekh kar ek pyari smile aur wave karein.',
      stars: 10,
      icon: Icons.sentiment_very_satisfied_rounded,
      color: Color(0xFFF43F5E),
    ),
    DailyChallengeTask(
      id: 'dt_ll_21',
      category: 'Animals',
      title: 'Buzz Like a Busy Bee',
      tip: 'Chhoti si "Bzzzz" awaaz nikal kar batayein ki bee kya banati hai.',
      stars: 10,
      icon: Icons.bolt_rounded,
      color: Color(0xFFCA8A04),
    ),
    DailyChallengeTask(
      id: 'dt_ll_22',
      category: 'Habits',
      title: 'Share a Toy or Snack Nicely',
      tip: 'Bhai-behan ya dost ke saath milkar khelna ya share karna seekhein.',
      stars: 15,
      icon: Icons.volunteer_activism_rounded,
      color: Color(0xFF15803D),
    ),
    DailyChallengeTask(
      id: 'dt_ll_23',
      category: 'Move',
      title: 'Stand on One Foot for 5 Seconds',
      tip: 'Ek pair par balance banate hue 5 tak ginti karein.',
      stars: 15,
      icon: Icons.accessibility_new_rounded,
      color: Color(0xFF4F46E5),
    ),
    DailyChallengeTask(
      id: 'dt_ll_24',
      category: 'Counting',
      title: 'Count Up to 10 Loudly',
      tip: '1 se 10 tak saaf awaaz mein ginti sunayein.',
      stars: 15,
      icon: Icons.format_list_numbered_rounded,
      color: Color(0xFF65A30D),
    ),
    DailyChallengeTask(
      id: 'dt_ll_25',
      category: 'Habits',
      title: 'Good Night & Tidy Bedtime',
      tip: 'Sone se pehle apni chhoti cheezein kinare rakhein aur "Good Night" bolein.',
      stars: 15,
      icon: Icons.nightlight_round,
      color: Color(0xFF5B21B6),
    ),
  ];

  static const List<DailyChallengeTask> _juniorTasks = [
    DailyChallengeTask(
      id: 'dt_je_01',
      category: 'Study',
      title: 'Read 1 Page From Any Story Book',
      tip: 'Ek page dhyan se padhein aur usmein aaye 2 naye words underline karein.',
      stars: 15,
      icon: Icons.menu_book_rounded,
      color: Color(0xFF2563EB),
    ),
    DailyChallengeTask(
      id: 'dt_je_02',
      category: 'Maths',
      title: 'Solve 5 Mental Sums in Your Head',
      tip: 'Bina pen-paper ke 5 addition/subtraction ya multiplication sums solve karein.',
      stars: 15,
      icon: Icons.calculate_rounded,
      color: Color(0xFF4F46E5),
    ),
    DailyChallengeTask(
      id: 'dt_je_03',
      category: 'Eco',
      title: 'Check & Turn Off Extra Lights/Fans',
      tip: 'Jis room mein koi na ho, wahan ki light ya switch off karke bijli bachayein.',
      stars: 15,
      icon: Icons.eco_rounded,
      color: Color(0xFF16A34A),
    ),
    DailyChallengeTask(
      id: 'dt_je_04',
      category: 'Habits',
      title: 'Pack Your School Bag for Tomorrow',
      tip: 'Time-table ke hisaab se books, notebook aur pencil box bag mein rakhein.',
      stars: 20,
      icon: Icons.backpack_rounded,
      color: Color(0xFF7C3AED),
    ),
    DailyChallengeTask(
      id: 'dt_je_05',
      category: 'Study',
      title: 'Learn 3 New Words & Their Meaning',
      tip: '3 naye English ya Hindi words seekhein aur unka matlab samjhein.',
      stars: 15,
      icon: Icons.spellcheck_rounded,
      color: Color(0xFF9333EA),
    ),
    DailyChallengeTask(
      id: 'dt_je_06',
      category: 'Science',
      title: 'Observe Sky or Clouds for 2 Minutes',
      tip: 'Aasmaan, dhoop, baadal ya hawa ko dekh kar 1 interesting baat sochein.',
      stars: 15,
      icon: Icons.public_rounded,
      color: Color(0xFF0284C7),
    ),
    DailyChallengeTask(
      id: 'dt_je_07',
      category: 'Move',
      title: 'Do 15 Jumping Jacks',
      tip: '15 jumping jacks karke apni energy aur stamina boost karein.',
      stars: 15,
      icon: Icons.fitness_center_rounded,
      color: Color(0xFFEA580C),
    ),
    DailyChallengeTask(
      id: 'dt_je_08',
      category: 'Eco',
      title: 'Save Water While Brushing & Washing',
      tip: 'Brush karte waqt nal (tap) band rakhein aur paani waste na hone dein.',
      stars: 15,
      icon: Icons.water_drop_rounded,
      color: Color(0xFF0891B2),
    ),
    DailyChallengeTask(
      id: 'dt_je_09',
      category: 'Maths',
      title: 'Practice One Multiplication Table',
      tip: 'Koi ek table (jaise 4, 6, 7, ya 8) bina dekhe bolne ya likhne ki koshish karein.',
      stars: 15,
      icon: Icons.grid_on_rounded,
      color: Color(0xFF1D4ED8),
    ),
    DailyChallengeTask(
      id: 'dt_je_10',
      category: 'Habits',
      title: 'Keep Study Desk Clean & Organized',
      tip: 'Apni study table/desk se extra papers ya wrappers hata kar saaf rakhein.',
      stars: 15,
      icon: Icons.desk_rounded,
      color: Color(0xFF059669),
    ),
    DailyChallengeTask(
      id: 'dt_je_11',
      category: 'Science',
      title: 'Name 4 Planets or Sense Organs',
      tip: '4 planets ya 5 sense organs ke naam aur unka kaam batayein.',
      stars: 15,
      icon: Icons.science_rounded,
      color: Color(0xFF0D9488),
    ),
    DailyChallengeTask(
      id: 'dt_je_12',
      category: 'Eco',
      title: 'Sort Dry & Wet Waste Properly',
      tip: 'Kachra sahi dustbin mein dalein aur ghar walon ko bhi remind karein.',
      stars: 20,
      icon: Icons.recycling_rounded,
      color: Color(0xFF15803D),
    ),
    DailyChallengeTask(
      id: 'dt_je_13',
      category: 'Study',
      title: 'Speak 3 Full Sentences About Your Day',
      tip: 'Aaj ka apna din 3 poore sentences mein describe karein.',
      stars: 15,
      icon: Icons.record_voice_over_rounded,
      color: Color(0xFFC026D3),
    ),
    DailyChallengeTask(
      id: 'dt_je_14',
      category: 'Move',
      title: 'Stretch Neck, Shoulders & Back',
      tip: 'Padhne ya screen dekhne ke baad halka stretching exercise karein.',
      stars: 15,
      icon: Icons.accessibility_new_rounded,
      color: Color(0xFF6366F1),
    ),
    DailyChallengeTask(
      id: 'dt_je_15',
      category: 'Maths',
      title: 'Spot 3 Numbers Around Your House',
      tip: 'Clock, price tag, calendar ya page number mein 3 numbers dekhein.',
      stars: 10,
      icon: Icons.looks_one_rounded,
      color: Color(0xFF3B82F6),
    ),
    DailyChallengeTask(
      id: 'dt_je_16',
      category: 'Habits',
      title: 'Help Parents With One Small Chore',
      tip: 'Paani bharna, table lagana ya kapde fold karne mein madad karein.',
      stars: 20,
      icon: Icons.volunteer_activism_rounded,
      color: Color(0xFFDB2777),
    ),
    DailyChallengeTask(
      id: 'dt_je_17',
      category: 'Science',
      title: 'Find One Solid, Liquid & Gas Example',
      tip: 'Har ek ka 1 example sochein — jaise book, water, aur air.',
      stars: 15,
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFF7E22CE),
    ),
    DailyChallengeTask(
      id: 'dt_je_18',
      category: 'Eco',
      title: 'Water a Plant or Check Soil Moisture',
      tip: 'Gamle ya garden ke podhe ko zaroorat ke hisaab se paani dein.',
      stars: 15,
      icon: Icons.yard_rounded,
      color: Color(0xFF16A34A),
    ),
    DailyChallengeTask(
      id: 'dt_je_19',
      category: 'Study',
      title: 'Spell 5 Words Without Mistakes',
      tip: '5 words ki spelling dhyan se yaad karke check karein.',
      stars: 15,
      icon: Icons.check_box_rounded,
      color: Color(0xFFD97706),
    ),
    DailyChallengeTask(
      id: 'dt_je_20',
      category: 'Move',
      title: 'Spot-Jog for 45 Seconds',
      tip: 'Apni jagah par 45 seconds tak halka jog karein aur deep breath lein.',
      stars: 15,
      icon: Icons.directions_run_rounded,
      color: Color(0xFFE11D48),
    ),
    DailyChallengeTask(
      id: 'dt_je_21',
      category: 'Maths',
      title: 'Count By 2s or 5s Up to 50',
      tip: 'Skip counting (2, 4, 6... ya 5, 10, 15...) practice karein.',
      stars: 15,
      icon: Icons.trending_up_rounded,
      color: Color(0xFF4338CA),
    ),
    DailyChallengeTask(
      id: 'dt_je_22',
      category: 'Habits',
      title: 'No Screen 30 Mins Before Sleep',
      tip: 'Sone se 30 minute pehle phone/TV band karke relax karein.',
      stars: 20,
      icon: Icons.bedtime_rounded,
      color: Color(0xFF4C1D95),
    ),
    DailyChallengeTask(
      id: 'dt_je_23',
      category: 'Science',
      title: 'Ask 1 "Why" or "How" Question',
      tip: 'Aaj kisi cheez ke baare mein ek smart sawal poochein aur jawab jaanein.',
      stars: 15,
      icon: Icons.psychology_rounded,
      color: Color(0xFF0284C7),
    ),
    DailyChallengeTask(
      id: 'dt_je_24',
      category: 'Eco',
      title: 'Reuse a Bag, Bottle or Box',
      tip: 'Fekne ke bajay kisi cheez ko dobara kaam mein laane ka idea sochein.',
      stars: 15,
      icon: Icons.autorenew_rounded,
      color: Color(0xFF0D9488),
    ),
    DailyChallengeTask(
      id: 'dt_je_25',
      category: 'Study',
      title: 'Summarize What You Learned Today',
      tip: 'Aaj aapne games ya school mein jo best seekha, woh 2 lines mein batayein.',
      stars: 20,
      icon: Icons.emoji_events_rounded,
      color: Color(0xFFB45309),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();

    _pool = widget.isLittleLearners ? _littleTasks : _juniorTasks;
    _deck = NoRepeatDeck<DailyChallengeTask>(_pool, _random);
    _generateNewSet(incrementRevision: false);
  }

  @override
  void dispose() {
    _ambientController.dispose();
    super.dispose();
  }

  List<String> get _categories {
    final cats = <String>{'All'};
    for (final t in _pool) {
      cats.add(t.category);
    }
    return cats.toList();
  }

  void _generateNewSet({bool incrementRevision = true}) {
    final filtered = _selectedCategory == 'All'
        ? _pool
        : _pool.where((t) => t.category == _selectedCategory).toList();

    final count = math.min(6, filtered.length);
    final picked = <DailyChallengeTask>[];

    if (_selectedCategory == 'All') {
      for (int i = 0; i < count; i++) {
        picked.add(_deck.next());
      }
    } else {
      final tempDeck = NoRepeatDeck<DailyChallengeTask>(filtered, _random);
      for (int i = 0; i < count; i++) {
        picked.add(tempDeck.next());
      }
    }

    setState(() {
      _activeSet = picked;
      if (incrementRevision) {
        _setRevision++;
      }
    });
  }

  void _toggleTask(DailyChallengeTask task) {
    if (_completedIds.contains(task.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yeh task already complete ho chuka hai!'),
        ),
      );
      return;
    }

    setState(() {
      _completedIds.add(task.id);
      _earnedStars += task.stars;
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedInSet =
        _activeSet.where((t) => _completedIds.contains(t.id)).length;
    final progress =
    _activeSet.isEmpty ? 0.0 : completedInSet / _activeSet.length;

    return Scaffold(
      body: Mindora3DBackground(
        theme: widget.isLittleLearners
            ? MindoraBgTheme.little
            : MindoraBgTheme.junior,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _3DRoundBackButton(
                          onTap: () => Navigator.pop(context, _earnedStars),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Daily Task Challenge',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                widget.isLittleLearners
                                    ? '1–5 YRS  •  ${_pool.length} 3D TASKS'
                                    : '6–10 YRS  •  ${_pool.length} SMART TASKS',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _ambientController,
                          builder: (context, child) {
                            final bob = math.sin(
                                _ambientController.value * 2 * math.pi) *
                                3.0;
                            return Transform.translate(
                              offset: Offset(0, bob),
                              child: child,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFF1A8), Color(0xFFFFC43D)],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x66312E81),
                                  offset: Offset(0, 4),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Text(
                              '⭐ +$_earnedStars',
                              style: const TextStyle(
                                color: Color(0xFF1E1B4B),
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.white, Color(0xFFF3EEFF)],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white, width: 2.5),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x55312E81),
                            offset: Offset(0, 6),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Today’s Set: $completedInSet / ${_activeSet.length} Done',
                                style: const TextStyle(
                                  color: Color(0xFF1E1B4B),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13.5,
                                ),
                              ),
                              _3DMiniPillButton(
                                icon: Icons.refresh_rounded,
                                label: 'NEW SET',
                                onTap: () => _generateNewSet(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: progress),
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOutCubic,
                              builder: (context, value, _) {
                                return LinearProgressIndicator(
                                  value: value,
                                  minHeight: 10,
                                  backgroundColor: const Color(0xFFE5DDF7),
                                  valueColor: const AlwaysStoppedAnimation(
                                    Color(0xFF16A34A),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final cat = _categories[index];
                          final selected = cat == _selectedCategory;
                          return ChoiceChip(
                            selected: selected,
                            label: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF1E1B4B),
                              ),
                            ),
                            selectedColor: const Color(0xFF4C1D95),
                            backgroundColor: Colors.white,
                            onSelected: (_) {
                              setState(() => _selectedCategory = cat);
                              _generateNewSet();
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    ..._activeSet.map((task) {
                      final done = _completedIds.contains(task.id);
                      return _3DTaskCard(
                        key: ValueKey('$_setRevision-${task.id}'),
                        task: task,
                        done: done,
                        onTap: () => _toggleTask(task),
                      );
                    }),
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

class _3DTaskCard extends StatefulWidget {
  final DailyChallengeTask task;
  final bool done;
  final VoidCallback onTap;

  const _3DTaskCard({
    super.key,
    required this.task,
    required this.done,
    required this.onTap,
  });

  @override
  State<_3DTaskCard> createState() => _3DTaskCardState();
}

class _3DTaskCardState extends State<_3DTaskCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.done ? const Color(0xFF16A34A) : widget.task.color;
    final shadowColor =
        Color.lerp(baseColor, Colors.black, 0.36) ?? const Color(0xFF1E1B4B);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.94, end: 1.0),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GestureDetector(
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
                _pressed ? 0.97 : 1.0,
                _pressed ? 0.97 : 1.0,
                1.0,
                1.0,
              )
              ..rotateX(_pressed ? 0.05 : 0.0),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: widget.done
                    ? const [Color(0xFFDCFCE7), Color(0xFFBBF7D0)]
                    : const [Colors.white, Color(0xFFF8F5FF)],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: widget.done ? const Color(0xFF22C55E) : Colors.white,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: shadowColor.withValues(alpha: 0.45),
                  offset: Offset(0, _pressed ? 2 : 6),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  offset: const Offset(0, 8),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.lerp(baseColor, Colors.white, 0.25) ?? baseColor,
                        baseColor,
                      ],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor.withValues(alpha: 0.45),
                        offset: const Offset(0, 3),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Icon(
                    widget.done ? Icons.check_rounded : widget.task.icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.task.title,
                        style: TextStyle(
                          color: const Color(0xFF1E1B4B),
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          decoration:
                          widget.done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.task.tip,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: widget.done
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: widget.done
                          ? Colors.white
                          : const Color(0xFFF59E0B),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    widget.done ? 'DONE' : '+${widget.task.stars} ⭐',
                    style: TextStyle(
                      color: widget.done
                          ? Colors.white
                          : const Color(0xFF92400E),
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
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
}

class _3DMiniPillButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _3DMiniPillButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_3DMiniPillButton> createState() => _3DMiniPillButtonState();
}

class _3DMiniPillButtonState extends State<_3DMiniPillButton> {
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
        transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFE047), Color(0xFFFFB703)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB45309),
              offset: Offset(0, _pressed ? 1 : 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.icon, size: 15, color: const Color(0xFF1E1B4B)),
            const SizedBox(width: 4),
            Text(
              widget.label,
              style: const TextStyle(
                color: Color(0xFF1E1B4B),
                fontWeight: FontWeight.w900,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _3DRoundBackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _3DRoundBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            Icons.arrow_back_rounded,
            color: Color(0xFF312E81),
          ),
        ),
      ),
    );
  }
}