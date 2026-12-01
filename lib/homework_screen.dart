import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'game_content_bank.dart';
import 'widgets/mindora_3d_background.dart';

class HomeworkTask {
  final String id;
  final String subject;
  final String taskTitle;
  final String instruction;
  final int maxStars;
  final IconData icon;
  final Color color;

  const HomeworkTask({
    required this.id,
    required this.subject,
    required this.taskTitle,
    required this.instruction,
    required this.maxStars,
    required this.icon,
    required this.color,
  });
}

class HomeworkScreen extends StatefulWidget {
  final bool isLittleLearners;

  const HomeworkScreen({
    super.key,
    required this.isLittleLearners,
  });

  @override
  State<HomeworkScreen> createState() => _HomeworkScreenState();
}

class _HomeworkScreenState extends State<HomeworkScreen>
    with SingleTickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();
  final math.Random _random = math.Random();
  late final AnimationController _floatController;

  late final List<HomeworkTask> _allTasks;
  late final NoRepeatDeck<HomeworkTask> _taskDeck;
  final Set<String> _claimedTaskIds = {};

  late HomeworkTask _currentTask;
  int _taskRevision = 0;
  File? _photoFile;
  bool _checkedNeatness = true;
  bool _checkedAllSteps = true;
  int? _givenRating;
  int? _lastRewardEarned;
  int _earnedStars = 0;
  String _ratingMessage = '';

  static const List<HomeworkTask> _littleTasks = [
    HomeworkTask(
      id: 'hw_ll_1',
      subject: 'Drawing',
      taskTitle: 'Draw a Sun, Tree & Ball',
      instruction:
      'Apni book mein ek Sun, ek Tree aur ek Ball banayein aur unmein rang bharein. Phir photo lein.',
      maxStars: 15,
      icon: Icons.palette_rounded,
      color: Color(0xFFEC4899),
    ),
    HomeworkTask(
      id: 'hw_ll_2',
      subject: 'Counting',
      taskTitle: 'Write Numbers 1 to 5',
      instruction:
      'Copy mein 1 se 5 tak numbers likhein aur har number ke aage utne chhote golay (circles) banayein.',
      maxStars: 15,
      icon: Icons.looks_one_rounded,
      color: Color(0xFF10B981),
    ),
    HomeworkTask(
      id: 'hw_ll_3',
      subject: 'Animals',
      taskTitle: 'Trace Cow & Dog Name',
      instruction:
      'Book mein COW aur DOG likhne ki practice karein aur page ki photo attach karein.',
      maxStars: 15,
      icon: Icons.pets_rounded,
      color: Color(0xFFF59E0B),
    ),
    HomeworkTask(
      id: 'hw_ll_4',
      subject: 'Colours',
      taskTitle: 'Red, Blue & Yellow Boxes',
      instruction:
      '3 boxes banayein aur unmein Red, Blue aur Yellow colour fill karke photo click karein.',
      maxStars: 15,
      icon: Icons.color_lens_rounded,
      color: Color(0xFFEF4444),
    ),
    HomeworkTask(
      id: 'hw_ll_5',
      subject: 'Shapes',
      taskTitle: 'Draw Circle, Star & Heart',
      instruction:
      'Page par Circle, Star aur Heart banayein aur har ek ke neeche naam likhne ki koshish karein.',
      maxStars: 15,
      icon: Icons.category_rounded,
      color: Color(0xFF3B82F6),
    ),
    HomeworkTask(
      id: 'hw_ll_6',
      subject: 'Counting',
      taskTitle: 'Count 6 to 10 Stars',
      instruction:
      'Copy mein 8 stars banayein aur unhe gin kar neeche number 8 likhein.',
      maxStars: 15,
      icon: Icons.star_rounded,
      color: Color(0xFF059669),
    ),
    HomeworkTask(
      id: 'hw_ll_7',
      subject: 'Drawing',
      taskTitle: 'Happy Smiley Face',
      instruction:
      'Ek bada Smiley face draw karein — aankhein, smile aur rang bhar kar photo lein.',
      maxStars: 15,
      icon: Icons.sentiment_satisfied_alt_rounded,
      color: Color(0xFF8B5CF6),
    ),
    HomeworkTask(
      id: 'hw_ll_8',
      subject: 'Animals',
      taskTitle: 'Draw a Cute Fish in Water',
      instruction:
      'Neeli waves banayein aur beech mein ek rang-birangi fish banakar photo attach karein.',
      maxStars: 15,
      icon: Icons.water_rounded,
      color: Color(0xFF06B6D4),
    ),
    HomeworkTask(
      id: 'hw_ll_9',
      subject: 'Colours',
      taskTitle: 'Green Leaf & Orange Carrot',
      instruction:
      'Ek green leaf aur ek orange carrot draw karein aur dono mein sahi rang bharein.',
      maxStars: 15,
      icon: Icons.eco_rounded,
      color: Color(0xFF16A34A),
    ),
    HomeworkTask(
      id: 'hw_ll_10',
      subject: 'Shapes',
      taskTitle: 'House Using Square & Triangle',
      instruction:
      'Square aur Triangle ki madad se ek chhota sa ghar (house) banayein aur photo lein.',
      maxStars: 15,
      icon: Icons.home_rounded,
      color: Color(0xFFD97706),
    ),
    HomeworkTask(
      id: 'hw_ll_11',
      subject: 'Counting',
      taskTitle: 'Match Dots With Numbers 1–5',
      instruction:
      'Ek taraf 1 se 5 dots aur doosri taraf numbers likh kar line se match karein.',
      maxStars: 15,
      icon: Icons.format_list_numbered_rounded,
      color: Color(0xFF6366F1),
    ),
    HomeworkTask(
      id: 'hw_ll_12',
      subject: 'Drawing',
      taskTitle: 'Rainbow in the Sky',
      instruction:
      'Book mein ek sundar Rainbow banayein aur aas-paas 2 baadal (clouds) draw karein.',
      maxStars: 15,
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFEA580C),
    ),
  ];

  static const List<HomeworkTask> _juniorTasks = [
    HomeworkTask(
      id: 'hw_je_1',
      subject: 'Maths',
      taskTitle: 'Solve 5 Addition & Subtraction Sums',
      instruction:
      'Notebook mein 5 addition/subtraction sawal solve karein (steps dikhate hue) aur photo upload karein.',
      maxStars: 20,
      icon: Icons.calculate_rounded,
      color: Color(0xFF2563EB),
    ),
    HomeworkTask(
      id: 'hw_je_2',
      subject: 'Spelling',
      taskTitle: 'Write 5 New Words & Sentences',
      instruction:
      'Apni book mein 5 naye shabd likhein aur har ek par 1 chhota sentence banayein.',
      maxStars: 20,
      icon: Icons.spellcheck_rounded,
      color: Color(0xFF7C3AED),
    ),
    HomeworkTask(
      id: 'hw_je_3',
      subject: 'Science',
      taskTitle: 'Draw Water Cycle or Plant Parts',
      instruction:
      'Book mein neat diagram banayein (Water Cycle ya Plant ke parts) aur labels likh kar photo lein.',
      maxStars: 20,
      icon: Icons.public_rounded,
      color: Color(0xFF059669),
    ),
    HomeworkTask(
      id: 'hw_je_4',
      subject: 'Eco',
      taskTitle: '3 Ways to Save Water & Trees',
      instruction:
      'Notebook mein "Save Earth" par 3 clear points likhein aur ek chhota eco badge draw karein.',
      maxStars: 20,
      icon: Icons.eco_rounded,
      color: Color(0xFF15803D),
    ),
    HomeworkTask(
      id: 'hw_je_5',
      subject: 'Maths',
      taskTitle: 'Multiplication Tables 2 & 5',
      instruction:
      '2 aur 5 ka table neat handwriting mein likhein aur har ek se 2 word problem/sum banayein.',
      maxStars: 20,
      icon: Icons.grid_on_rounded,
      color: Color(0xFF1D4ED8),
    ),
    HomeworkTask(
      id: 'hw_je_6',
      subject: 'Spelling',
      taskTitle: 'Opposite Words Pair (6 Pairs)',
      instruction:
      '6 opposite words ki pairs likhein (jaise Hot–Cold, Big–Small, Day–Night) aur photo attach karein.',
      maxStars: 20,
      icon: Icons.menu_book_rounded,
      color: Color(0xFF9333EA),
    ),
    HomeworkTask(
      id: 'hw_je_7',
      subject: 'Science',
      taskTitle: 'Solar System Planets List',
      instruction:
      'Suraj ke aas-paas ke planets ke naam order mein likhein aur Earth par star mark karein.',
      maxStars: 20,
      icon: Icons.rocket_launch_rounded,
      color: Color(0xFF0284C7),
    ),
    HomeworkTask(
      id: 'hw_je_8',
      subject: 'Eco',
      taskTitle: 'Wet vs Dry Waste Chart',
      instruction:
      '2 columns banayein: Wet Waste (fruit peels, leaves) aur Dry Waste (paper, plastic) — 4-4 examples likhein.',
      maxStars: 20,
      icon: Icons.recycling_rounded,
      color: Color(0xFF0D9488),
    ),
    HomeworkTask(
      id: 'hw_je_9',
      subject: 'Maths',
      taskTitle: 'Number Patterns & Missing Numbers',
      instruction:
      'Khud se 4 number patterns banayein (jaise skip counting by 3, 4, 10) aur solve karke photo lein.',
      maxStars: 20,
      icon: Icons.extension_rounded,
      color: Color(0xFF4F46E5),
    ),
    HomeworkTask(
      id: 'hw_je_10',
      subject: 'Spelling',
      taskTitle: 'Silent Letters or Rhyming Words',
      instruction:
      '5 rhyming word pairs likhein (jaise Sun–Fun, Tree–Bee, Cake–Lake) aur neatness check karein.',
      maxStars: 20,
      icon: Icons.auto_stories_rounded,
      color: Color(0xFFC026D3),
    ),
    HomeworkTask(
      id: 'hw_je_11',
      subject: 'Science',
      taskTitle: '5 Sense Organs & Their Work',
      instruction:
      '5 sense organs ke naam aur unka 1-1 kaam likh kar notebook page ki photo lein.',
      maxStars: 20,
      icon: Icons.psychology_rounded,
      color: Color(0xFF0891B2),
    ),
    HomeworkTask(
      id: 'hw_je_12',
      subject: 'Eco',
      taskTitle: 'My Daily Green Habit Pledge',
      instruction:
      'Aaj aapne paani, bijli ya kachra bachane ke liye kya kiya — 4 lines mein likh kar photo upload karein.',
      maxStars: 20,
      icon: Icons.volunteer_activism_rounded,
      color: Color(0xFF16A34A),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();

    _allTasks = widget.isLittleLearners ? _littleTasks : _juniorTasks;
    _taskDeck = NoRepeatDeck<HomeworkTask>(_allTasks, _random);
    _currentTask = _taskDeck.next();
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  void _loadNextHomework({HomeworkTask? specificTask}) {
    setState(() {
      _currentTask = specificTask ?? _taskDeck.next();
      _taskRevision++;
      _photoFile = null;
      _givenRating = null;
      _lastRewardEarned = null;
      _ratingMessage = '';
      _checkedNeatness = true;
      _checkedAllSteps = true;
    });
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 75,
        maxWidth: 1280,
      );
      if (picked == null || !mounted) return;

      setState(() {
        _photoFile = File(picked.path);
        _givenRating = null;
        _lastRewardEarned = null;
        _ratingMessage = '';
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo select nahi ho payi: $e')),
      );
    }
  }

  void _evaluateHomework() {
    if (_photoFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pehle book ki photo camera ya gallery se add karein!'),
        ),
      );
      return;
    }

    if (_claimedTaskIds.contains(_currentTask.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
          Text('Is homework ka reward mil chuka hai — agla task try karein!'),
        ),
      );
      return;
    }

    int starsOutOf5 = 3;
    String msg = 'Good effort! Keep practicing neatness.';

    if (_checkedNeatness && _checkedAllSteps) {
      starsOutOf5 = 5;
      msg = 'Superstar Work! Neat handwriting & complete steps!';
    } else if (_checkedNeatness || _checkedAllSteps) {
      starsOutOf5 = 4;
      msg = 'Great Job! Thoda aur practice se 5-star pakka!';
    }

    final reward = ((starsOutOf5 / 5) * _currentTask.maxStars).round();

    setState(() {
      _givenRating = starsOutOf5;
      _lastRewardEarned = reward;
      _ratingMessage = msg;
      _claimedTaskIds.add(_currentTask.id);
      _earnedStars += reward;
    });
  }

  @override
  Widget build(BuildContext context) {
    final task = _currentTask;
    final alreadyClaimed = _claimedTaskIds.contains(task.id);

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
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _3DRoundBackButton(
                          onTap: () => Navigator.pop(context, _earnedStars),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Homework & Photo Check',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _floatController,
                          builder: (context, child) {
                            final bob =
                                math.sin(_floatController.value * 2 * math.pi) *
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
                                  color: Color(0x664C1D95),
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
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            'Completed: ${_claimedTaskIds.length}/${_allTasks.length} Tasks',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        _3DMiniButton(
                          icon: Icons.shuffle_rounded,
                          label: 'NEW TASK',
                          onTap: () => _loadNextHomework(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _allTasks.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final item = _allTasks[index];
                          final selected = item.id == task.id;
                          final done = _claimedTaskIds.contains(item.id);
                          return ChoiceChip(
                            selected: selected,
                            avatar: done
                                ? const Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: Color(0xFF16A34A),
                            )
                                : null,
                            label: Text(
                              '${item.subject} #${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF1E1B4B),
                              ),
                            ),
                            selectedColor: item.color,
                            backgroundColor: Colors.white,
                            onSelected: (_) =>
                                _loadNextHomework(specificTask: item),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    TweenAnimationBuilder<double>(
                      key: ValueKey('task-$_taskRevision-${task.id}'),
                      tween: Tween(begin: 0.95, end: 1.0),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutBack,
                      builder: (context, scale, child) {
                        return Transform.scale(scale: scale, child: child);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Color(0xFFF5F3FF)],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white, width: 2.5),
                          boxShadow: [
                            BoxShadow(
                              color: (Color.lerp(
                                task.color,
                                Colors.black,
                                0.35,
                              ) ??
                                  const Color(0xFF4C1D95))
                                  .withValues(alpha: 0.45),
                              offset: const Offset(0, 6),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color.lerp(
                                          task.color,
                                          Colors.white,
                                          0.24,
                                        ) ??
                                            task.color,
                                        task.color,
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    task.icon,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    task.taskTitle,
                                    style: const TextStyle(
                                      color: Color(0xFF1E1B4B),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: const Color(0xFFF59E0B),
                                    ),
                                  ),
                                  child: Text(
                                    'Up to ${task.maxStars} ⭐',
                                    style: const TextStyle(
                                      color: Color(0xFF92400E),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              task.instruction,
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 13,
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _3DPressButton(
                            icon: Icons.camera_alt_rounded,
                            label: 'CAMERA',
                            gradientColors: const [
                              Color(0xFFFFE047),
                              Color(0xFFFFB703),
                            ],
                            foregroundColor: const Color(0xFF1E1B4B),
                            shadowColor: const Color(0xFFB45309),
                            onTap: () => _pickPhoto(ImageSource.camera),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _3DPressButton(
                            icon: Icons.photo_library_rounded,
                            label: 'GALLERY',
                            gradientColors: const [
                              Colors.white,
                              Color(0xFFF3E8FF),
                            ],
                            foregroundColor: const Color(0xFF4C1D95),
                            shadowColor: const Color(0xFF312E81),
                            onTap: () => _pickPhoto(ImageSource.gallery),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      height: 210,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white,
                          width: 2.5,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x444C1D95),
                            offset: Offset(0, 6),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: _photoFile == null
                            ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Book mein solve karke yahan photo lagayein',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF6B7280),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        )
                            : Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.file(
                              _photoFile!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: CircleAvatar(
                                backgroundColor: Colors.black54,
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _photoFile = null;
                                      _givenRating = null;
                                      _lastRewardEarned = null;
                                      _ratingMessage = '';
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x334C1D95),
                            offset: Offset(0, 4),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Column(
                          children: [
                            CheckboxListTile(
                              tileColor: Colors.white,
                              value: _checkedAllSteps,
                              onChanged: (val) => setState(
                                    () => _checkedAllSteps = val ?? false,
                              ),
                              title: const Text(
                                'Saare questions / steps poore kiye',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            CheckboxListTile(
                              tileColor: Colors.white,
                              value: _checkedNeatness,
                              onChanged: (val) => setState(
                                    () => _checkedNeatness = val ?? false,
                              ),
                              title: const Text(
                                'Likhai / drawing saaf-suthri hai',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _3DPressButton(
                      icon: alreadyClaimed
                          ? Icons.check_circle_rounded
                          : Icons.grade_rounded,
                      label: alreadyClaimed
                          ? 'REWARD ALREADY CLAIMED'
                          : 'GET HOMEWORK RATING',
                      gradientColors: alreadyClaimed
                          ? [Colors.grey.shade400, Colors.grey.shade500]
                          : const [Color(0xFF22C55E), Color(0xFF15803D)],
                      foregroundColor: Colors.white,
                      shadowColor: alreadyClaimed
                          ? Colors.grey.shade700
                          : const Color(0xFF14532D),
                      onTap: alreadyClaimed ? () {} : _evaluateHomework,
                    ),
                    if (_givenRating != null) ...[
                      const SizedBox(height: 14),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.9, end: 1.0),
                        duration: const Duration(milliseconds: 360),
                        curve: Curves.elasticOut,
                        builder: (context, scale, child) {
                          return Transform.scale(scale: scale, child: child);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFDCFCE7), Color(0xFFBBF7D0)],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: const Color(0xFF22C55E),
                              width: 2,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x4415803D),
                                offset: Offset(0, 5),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Rating: $_givenRating / 5 Stars  •  +${_lastRewardEarned ?? 0} ⭐',
                                style: const TextStyle(
                                  color: Color(0xFF14532D),
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _ratingMessage,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Color(0xFF166534),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              _3DPressButton(
                                icon: Icons.arrow_forward_rounded,
                                label: 'NEXT HOMEWORK TASK',
                                gradientColors: const [
                                  Color(0xFF16A34A),
                                  Color(0xFF15803D),
                                ],
                                foregroundColor: Colors.white,
                                shadowColor: const Color(0xFF14532D),
                                onTap: () => _loadNextHomework(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class _3DPressButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final List<Color> gradientColors;
  final Color foregroundColor;
  final Color shadowColor;
  final VoidCallback onTap;

  const _3DPressButton({
    required this.icon,
    required this.label,
    required this.gradientColors,
    required this.foregroundColor,
    required this.shadowColor,
    required this.onTap,
  });

  @override
  State<_3DPressButton> createState() => _3DPressButtonState();
}

class _3DPressButtonState extends State<_3DPressButton> {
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
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: widget.gradientColors,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: widget.shadowColor,
              offset: Offset(0, _pressed ? 1 : 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, color: widget.foregroundColor, size: 20),
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: widget.foregroundColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 12.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _3DMiniButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _3DMiniButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_3DMiniButton> createState() => _3DMiniButtonState();
}

class _3DMiniButtonState extends State<_3DMiniButton> {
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
            colors: [Colors.white, Color(0xFFF3E8FF)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFF312E81),
              offset: Offset(0, 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.icon, size: 17, color: const Color(0xFF4C1D95)),
            const SizedBox(width: 4),
            Text(
              widget.label,
              style: const TextStyle(
                color: Color(0xFF4C1D95),
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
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
            color: Color(0xFF4C1D95),
          ),
        ),
      ),
    );
  }
}