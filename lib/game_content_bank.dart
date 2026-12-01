import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'main.dart';

class QuizQuestion {
  final String prompt;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion(this.prompt, this.options, this.correctIndex);
}

class VisualOption {
  final String label;
  final IconData icon;
  final Color color;

  const VisualOption(this.label, this.icon, this.color);
}

class AnimalEntry {
  final String name;
  final String soundText;
  final IconData icon;
  final Color color;
  final String? soundAsset;

  const AnimalEntry({
    required this.name,
    required this.soundText,
    required this.icon,
    required this.color,
    this.soundAsset,
  });
}

class NoRepeatDeck<T> {
  final List<T> _source;
  final math.Random _random;
  final List<T> _queue = [];
  T? _lastItem;

  NoRepeatDeck(this._source, [math.Random? random])
      : _random = random ?? math.Random() {
    _refill();
  }

  void _refill() {
    _queue
      ..clear()
      ..addAll(_source);
    _queue.shuffle(_random);

    if (_queue.length > 1 && _lastItem != null && _queue.first == _lastItem) {
      final swapIdx = _random.nextInt(_queue.length - 1) + 1;
      final temp = _queue[0];
      _queue[0] = _queue[swapIdx];
      _queue[swapIdx] = temp;
    }
  }

  T next() {
    if (_queue.isEmpty) {
      _refill();
    }
    final item = _queue.removeAt(0);
    _lastItem = item;
    return item;
  }
}

class GameContentBank {
  // 1. COLOURS (16 rich colours)
  static const List<VisualOption> colours = [
    VisualOption('Red', Icons.circle, Color(0xFFFF3B30)),
    VisualOption('Blue', Icons.circle, Color(0xFF007AFF)),
    VisualOption('Yellow', Icons.circle, Color(0xFFFFCC00)),
    VisualOption('Green', Icons.circle, Color(0xFF34C759)),
    VisualOption('Orange', Icons.circle, Color(0xFFFF9500)),
    VisualOption('Purple', Icons.circle, Color(0xFFAF52DE)),
    VisualOption('Pink', Icons.circle, Color(0xFFFF2D55)),
    VisualOption('Brown', Icons.circle, Color(0xFF8D6E63)),
    VisualOption('Black', Icons.circle, Color(0xFF1F2937)),
    VisualOption('Grey', Icons.circle, Color(0xFF9CA3AF)),
    VisualOption('Cyan', Icons.circle, Color(0xFF06B6D4)),
    VisualOption('Lime', Icons.circle, Color(0xFF84CC16)),
    VisualOption('Indigo', Icons.circle, Color(0xFF4F46E5)),
    VisualOption('Gold', Icons.circle, Color(0xFFEAB308)),
    VisualOption('Teal', Icons.circle, Color(0xFF0D9488)),
    VisualOption('Coral', Icons.circle, Color(0xFFFB7185)),
  ];

  // 2. SHAPES (14 shapes)
  static const List<VisualOption> shapes = [
    VisualOption('Circle', Icons.circle, Color(0xFFFF7043)),
    VisualOption('Star', Icons.star_rounded, Color(0xFFFFB300)),
    VisualOption('Square', Icons.square_rounded, Color(0xFF29B6F6)),
    VisualOption('Heart', Icons.favorite_rounded, Color(0xFFEC407A)),
    VisualOption('Triangle', Icons.change_history_rounded, Color(0xFF66BB6A)),
    VisualOption('Diamond', Icons.diamond_rounded, Color(0xFFAB47BC)),
    VisualOption('Hexagon', Icons.hexagon_rounded, Color(0xFF26A69A)),
    VisualOption('Pentagon', Icons.pentagon_rounded, Color(0xFF5C6BC0)),
    VisualOption('Moon', Icons.nightlight_round, Color(0xFFFFA726)),
    VisualOption('Sun', Icons.wb_sunny_rounded, Color(0xFFFDD835)),
    VisualOption('Cloud', Icons.cloud_rounded, Color(0xFF42A5F5)),
    VisualOption('Bolt', Icons.bolt_rounded, Color(0xFFFFCA28)),
    VisualOption('Drop', Icons.water_drop_rounded, Color(0xFF00ACC1)),
    VisualOption('Flower', Icons.local_florist_rounded, Color(0xFFF06292)),
  ];

  // 3. PAIR MATCH ICONS (24 items)
  static const List<VisualOption> pairItems = [
    VisualOption('Sun', Icons.wb_sunny_rounded, Color(0xFFF59E0B)),
    VisualOption('Moon', Icons.nightlight_round, Color(0xFF6366F1)),
    VisualOption('Leaf', Icons.eco_rounded, Color(0xFF10B981)),
    VisualOption('Bolt', Icons.bolt_rounded, Color(0xFFEAB308)),
    VisualOption('Rocket', Icons.rocket_launch_rounded, Color(0xFFEC4899)),
    VisualOption('Car', Icons.directions_car_rounded, Color(0xFFEF4444)),
    VisualOption('Train', Icons.train_rounded, Color(0xFF3B82F6)),
    VisualOption('Airplane', Icons.flight_rounded, Color(0xFF0EA5E9)),
    VisualOption('Apple', Icons.apple_rounded, Color(0xFFDC2626)),
    VisualOption('Cake', Icons.cake_rounded, Color(0xFFF43F5E)),
    VisualOption('Music', Icons.music_note_rounded, Color(0xFF8B5CF6)),
    VisualOption('Camera', Icons.camera_alt_rounded, Color(0xFF475569)),
    VisualOption('Book', Icons.menu_book_rounded, Color(0xFF2563EB)),
    VisualOption('Crown', Icons.workspace_premium_rounded, Color(0xFFD97706)),
    VisualOption('Umbrella', Icons.umbrella_rounded, Color(0xFF06B6D4)),
    VisualOption('Gift', Icons.card_giftcard_rounded, Color(0xFFDB2777)),
    VisualOption('Clock', Icons.access_time_filled_rounded, Color(0xFF059669)),
    VisualOption('Key', Icons.vpn_key_rounded, Color(0xFFB45309)),
    VisualOption('Bell', Icons.notifications_active_rounded, Color(0xFFF97316)),
    VisualOption('Football', Icons.sports_soccer_rounded, Color(0xFF16A34A)),
    VisualOption('Ice Cream', Icons.icecream_rounded, Color(0xFFE11D48)),
    VisualOption('Anchor', Icons.anchor_rounded, Color(0xFF1D4ED8)),
    VisualOption('Feather', Icons.flutter_dash_rounded, Color(0xFF7C3AED)),
    VisualOption('Fire', Icons.local_fire_department_rounded, Color(0xFFEA580C)),
  ];

  // 4. ANIMALS (Audio + Clue prompts)
  // Note: Only existing mp3 files are linked in soundAsset; others play clue prompt safely.
  static const List<AnimalEntry> animals = [
    AnimalEntry(
      name: 'Cow',
      soundText: 'Which animal says "Moo!" and gives us milk?',
      icon: Icons.pets_rounded,
      color: Color(0xFFFFA94D),
      soundAsset: 'sounds/cow.mp3',
    ),
    AnimalEntry(
      name: 'Dog',
      soundText: 'Which friendly pet says "Woof! Woof!"?',
      icon: Icons.cruelty_free_rounded,
      color: Color(0xFF56B8EA),
      soundAsset: 'sounds/dog.mp3',
    ),
    AnimalEntry(
      name: 'Bird',
      soundText: 'Which winged friend says "Tweet! Tweet!"?',
      icon: Icons.flutter_dash_rounded,
      color: Color(0xFF9B83E8),
      soundAsset: 'sounds/bird.mp3',
    ),
    AnimalEntry(
      name: 'Fish',
      soundText: 'Which water friend swims with fins and goes "Blub!"?',
      icon: Icons.water_rounded,
      color: Color(0xFF42C9A0),
      soundAsset: 'sounds/fish.mp3',
    ),
    AnimalEntry(
      name: 'Cat',
      soundText: 'Which soft pet says "Meow!" and loves milk?',
      icon: Icons.pets_rounded,
      color: Color(0xFFF472B6),
      soundAsset: 'sounds/cat.mp3',
    ),
    AnimalEntry(
      name: 'Lion',
      soundText: 'Which big jungle king says "Roar!"?',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFF59E0B),
      soundAsset: 'sounds/lion.mp3',
    ),
    AnimalEntry(
      name: 'Frog',
      soundText: 'Which green hopper says "Ribbit! Ribbit!"?',
      icon: Icons.eco_rounded,
      color: Color(0xFF22C55E),
      soundAsset: 'sounds/frog.mp3',
    ),
    AnimalEntry(
      name: 'Duck',
      soundText: 'Which pond bird says "Quack! Quack!"?',
      icon: Icons.water_drop_rounded,
      color: Color(0xFFEAB308),
      soundAsset: 'sounds/duck.mp3',
    ),
    AnimalEntry(
      name: 'Sheep',
      soundText: 'Which fluffy farm animal says "Baa!"?',
      icon: Icons.cloud_rounded,
      color: Color(0xFF64748B),
      soundAsset: 'sounds/sheep.mp3',
    ),
    AnimalEntry(
      name: 'Bee',
      soundText: 'Which tiny insect says "Buzz!" and makes honey?',
      icon: Icons.bolt_rounded,
      color: Color(0xFFD97706),
      soundAsset: 'sounds/bee.mp3',
    ),
    AnimalEntry(
      name: 'Elephant',
      soundText: 'Which giant animal has a long trunk and big ears?',
      icon: Icons.public_rounded,
      color: Color(0xFF6366F1),
      soundAsset: 'sounds/elephant.mp3',
    ),
    AnimalEntry(
      name: 'Monkey',
      soundText: 'Which playful animal loves bananas and swings on trees?',
      icon: Icons.park_rounded,
      color: Color(0xFF92400E),
      soundAsset: 'sounds/monkey.mp3',
    ),
    AnimalEntry(
      name: 'Rabbit',
      soundText: 'Which cute animal has long ears and hops for carrots?',
      icon: Icons.favorite_rounded,
      color: Color(0xFFEC4899),
      soundAsset: 'sounds/rabbit.mp3',
    ),
    AnimalEntry(
      name: 'Owl',
      soundText: 'Which night bird says "Hoot! Hoot!"?',
      icon: Icons.nightlight_round,
      color: Color(0xFF4F46E5),
      soundAsset: 'sounds/owl.mp3',
    ),
    AnimalEntry(
      name: 'Horse',
      soundText: 'Which fast animal says "Neigh!" and runs in fields?',
      icon: Icons.directions_run_rounded,
      color: Color(0xFFB45309),
      soundAsset: 'sounds/horse.mp3',
    ),
    AnimalEntry(
      name: 'Tiger',
      soundText: 'Which big cat has orange fur with black stripes?',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFFEA580C),
      soundAsset: 'sounds/tiger.mp3',
    ),
  ];

  // 5. QUESTION BANKS (45+ questions per mode!)
  static const Map<GameMode, List<QuizQuestion>> questionBanks = {
    GameMode.spelling: [
      QuizQuestion('Complete the word: S _ N', ['A', 'U', 'E', 'O'], 1),
      QuizQuestion('Complete the word: C A _', ['T', 'B', 'M', 'R'], 0),
      QuizQuestion('Complete the word: B _ O K', ['A', 'O', 'I', 'U'], 1),
      QuizQuestion('Complete the word: S T _ R', ['A', 'E', 'O', 'U'], 0),
      QuizQuestion('Complete the word: T R _ E', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: M _ O N', ['A', 'E', 'O', 'U'], 2),
      QuizQuestion('Complete the word: F I _ H', ['S', 'L', 'N', 'T'], 0),
      QuizQuestion('Complete the word: B _ R D', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: C A K _', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: L _ O N', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: A P P L _', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: H _ U S E', ['A', 'E', 'I', 'O'], 3),
      QuizQuestion('Complete the word: W _ T E R', ['A', 'E', 'I', 'O'], 0),
      QuizQuestion('Complete the word: R A _ N', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: C L _ U D', ['A', 'E', 'I', 'O'], 3),
      QuizQuestion('Complete the word: P L A N _', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: S M _ L E', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: G R _ E N', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: T I G _ R', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: Z _ B R A', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: M A N G _', ['A', 'E', 'I', 'O'], 3),
      QuizQuestion('Complete the word: T R A _ N', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: S C H _ O L', ['A', 'E', 'I', 'O'], 3),
      QuizQuestion('Complete the word: P E N C _ L', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: F L O W _ R', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: E A R T _', ['H', 'K', 'M', 'P'], 0),
      QuizQuestion('Complete the word: O C E _ N', ['A', 'E', 'I', 'O'], 0),
      QuizQuestion('Complete the word: R I V _ R', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: B R _ A D', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: M _ L K', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: S U G _ R', ['A', 'E', 'I', 'O'], 0),
      QuizQuestion('Complete the word: H O N _ Y', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: C H A _ R', ['A', 'E', 'I', 'O'], 2),
      QuizQuestion('Complete the word: T A B L _', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: W I N D _ W', ['A', 'E', 'I', 'O'], 3),
      QuizQuestion('Complete the word: B R I D G _', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: R O C K _ T', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: P L A N _ T', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: G A R D _ N', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Complete the word: F R I _ N D', ['A', 'E', 'I', 'O'], 1),
      QuizQuestion('Pick the correct spelling:', ['ELIPHANT', 'ELEPHANT', 'ELEFANT', 'ALIPHANT'], 1),
      QuizQuestion('Pick the correct spelling:', ['RAINBOW', 'RANBOW', 'RAINBO', 'REINBOW'], 0),
      QuizQuestion('Pick the correct spelling:', ['BUTERFLY', 'BUTTERFLY', 'BUTTERFLI', 'BATTERFLY'], 1),
      QuizQuestion('Pick the correct spelling:', ['MOUNTAEN', 'MOUNTAIN', 'MOUTAIN', 'MOUNTIN'], 1),
      QuizQuestion('Pick the correct spelling:', ['BICYCLE', 'BYCICLE', 'BICICLE', 'BICYCAL'], 0),
    ],

    GameMode.quiz: [
      QuizQuestion('How many days are in a week?', ['5', '6', '7', '8'], 2),
      QuizQuestion('How many months are in a year?', ['10', '11', '12', '14'], 2),
      QuizQuestion('Which shape has 3 sides?', ['Square', 'Triangle', 'Circle', 'Star'], 1),
      QuizQuestion('Red + Yellow makes which colour?', ['Green', 'Orange', 'Purple', 'Brown'], 1),
      QuizQuestion('How many legs does a spider have?', ['6', '8', '4', '10'], 1),
      QuizQuestion('Which season brings rain & umbrellas?', ['Winter', 'Monsoon', 'Autumn', 'Spring'], 1),
      QuizQuestion('What is the opposite of HOT?', ['Warm', 'Cold', 'Fast', 'Bright'], 1),
      QuizQuestion('How many hours are in one day?', ['12', '20', '24', '30'], 2),
      QuizQuestion('Which instrument has black & white keys?', ['Drum', 'Piano', 'Flute', 'Violin'], 1),
      QuizQuestion('What do bees make?', ['Honey', 'Butter', 'Jam', 'Juice'], 0),
      QuizQuestion('Which is the national bird of India?', ['Sparrow', 'Peacock', 'Parrot', 'Eagle'], 1),
      QuizQuestion('Which is the national animal of India?', ['Lion', 'Tiger', 'Elephant', 'Leopard'], 1),
      QuizQuestion('How many colours are in a rainbow?', ['5', '6', '7', '8'], 2),
      QuizQuestion('Which festival is known as the Festival of Lights?', ['Holi', 'Diwali', 'Eid', 'Pongal'], 1),
      QuizQuestion('Which direction does the Sun rise from?', ['West', 'North', 'East', 'South'], 2),
      QuizQuestion('Blue + Yellow makes which colour?', ['Purple', 'Green', 'Orange', 'Pink'], 1),
      QuizQuestion('How many wheels does a tricycle have?', ['2', '3', '4', '6'], 1),
      QuizQuestion('Which animal is called the Ship of the Desert?', ['Horse', 'Camel', 'Donkey', 'Yak'], 1),
      QuizQuestion('What is the capital of India?', ['Mumbai', 'New Delhi', 'Kolkata', 'Chennai'], 1),
      QuizQuestion('Which month has 28 or 29 days?', ['January', 'February', 'March', 'April'], 1),
      QuizQuestion('How many players are in a cricket team?', ['9', '10', '11', '12'], 2),
      QuizQuestion('Which is the largest land animal?', ['Rhino', 'Elephant', 'Giraffe', 'Hippo'], 1),
      QuizQuestion('Which bird cannot fly?', ['Crow', 'Ostrich', 'Pigeon', 'Swallow'], 1),
      QuizQuestion('What is a baby dog called?', ['Kitten', 'Puppy', 'Calf', 'Cub'], 1),
      QuizQuestion('What is a baby cat called?', ['Puppy', 'Kitten', 'Lamb', 'Foal'], 1),
      QuizQuestion('How many minutes are in 1 hour?', ['30', '45', '60', '90'], 2),
      QuizQuestion('Which traffic light means STOP?', ['Green', 'Yellow', 'Red', 'Blue'], 2),
      QuizQuestion('Which traffic light means GO?', ['Red', 'Green', 'Yellow', 'White'], 1),
      QuizQuestion('How many sides does a hexagon have?', ['5', '6', '7', '8'], 1),
      QuizQuestion('Which ocean is the largest?', ['Indian', 'Pacific', 'Atlantic', 'Arctic'], 1),
      QuizQuestion('Which fruit keeps the doctor away?', ['Banana', 'Apple', 'Grapes', 'Mango'], 1),
      QuizQuestion('What is the young one of a cow called?', ['Cub', 'Calf', 'Kid', 'Chick'], 1),
      QuizQuestion('Which sense organ helps us smell?', ['Eyes', 'Nose', 'Ears', 'Skin'], 1),
      QuizQuestion('How many continents are on Earth?', ['5', '6', '7', '8'], 2),
      QuizQuestion('Which is the tallest animal in the world?', ['Elephant', 'Giraffe', 'Zebra', 'Camel'], 1),
      QuizQuestion('What do caterpillars turn into?', ['Bees', 'Butterflies', 'Ants', 'Frogs'], 1),
      QuizQuestion('Which vehicle runs on railway tracks?', ['Bus', 'Train', 'Boat', 'Car'], 1),
      QuizQuestion('How many fingers do we have on both hands?', ['8', '10', '12', '5'], 1),
      QuizQuestion('Which day comes after Friday?', ['Thursday', 'Saturday', 'Sunday', 'Monday'], 1),
      QuizQuestion('What is frozen water called?', ['Steam', 'Ice', 'Cloud', 'Dew'], 1),
      QuizQuestion('Which festival is known as the Festival of Colours?', ['Diwali', 'Holi', 'Onam', 'Baisakhi'], 1),
      QuizQuestion('Where do fish live?', ['Trees', 'Water', 'Caves', 'Nests'], 1),
      QuizQuestion('Which animal gives us wool?', ['Cow', 'Sheep', 'Goat', 'Dog'], 1),
      QuizQuestion('How many zeros are in one hundred?', ['1', '2', '3', '4'], 1),
      QuizQuestion('Which is the fastest land animal?', ['Lion', 'Cheetah', 'Horse', 'Deer'], 1),
    ],

    GameMode.science: [
      QuizQuestion('Which planet do we live on?', ['Mars', 'Earth', 'Saturn', 'Venus'], 1),
      QuizQuestion('What gas do plants release for us to breathe?', ['Oxygen', 'Smoke', 'Dust', 'Steam'], 0),
      QuizQuestion('What is the closest star to Earth?', ['Polaris', 'The Sun', 'Sirius', 'Moon'], 1),
      QuizQuestion('Water freezes into ice when it gets...', ['Very Hot', 'Very Cold', 'Loud', 'Heavy'], 1),
      QuizQuestion('Which part of a plant grows underground?', ['Leaf', 'Root', 'Flower', 'Fruit'], 1),
      QuizQuestion('Light travels faster than...', ['Sound', 'Sunlight', 'Stars', 'Space'], 0),
      QuizQuestion('Which planet has famous bright rings?', ['Mercury', 'Saturn', 'Mars', 'Earth'], 1),
      QuizQuestion('Rain falls down from...', ['Clouds', 'Rocks', 'Sand', 'Roots'], 0),
      QuizQuestion('Which sense helps us hear music?', ['Sight', 'Hearing', 'Taste', 'Smell'], 1),
      QuizQuestion('What helps a magnet pull iron?', ['Magnetism', 'Gravity', 'Wind', 'Shadow'], 0),
      QuizQuestion('Which planet is called the Red Planet?', ['Venus', 'Mars', 'Jupiter', 'Neptune'], 1),
      QuizQuestion('Which is the largest planet in our solar system?', ['Earth', 'Jupiter', 'Mars', 'Mercury'], 1),
      QuizQuestion('What do plants need from sunlight to make food?', ['Energy', 'Sound', 'Ice', 'Sand'], 0),
      QuizQuestion('Which organ pumps blood in our body?', ['Brain', 'Heart', 'Lungs', 'Stomach'], 1),
      QuizQuestion('Which organ helps us breathe air?', ['Heart', 'Lungs', 'Liver', 'Kidneys'], 1),
      QuizQuestion('What force pulls objects toward the ground?', ['Magnetism', 'Gravity', 'Friction', 'Wind'], 1),
      QuizQuestion('Boiling water turns into...', ['Ice', 'Steam', 'Snow', 'Rock'], 1),
      QuizQuestion('Which part of a plant makes food using sunlight?', ['Root', 'Leaf', 'Seed', 'Bark'], 1),
      QuizQuestion('How many bones are in an adult human body?', ['106', '206', '306', '406'], 1),
      QuizQuestion('Which vitamin do we get from morning sunlight?', ['Vitamin A', 'Vitamin D', 'Vitamin C', 'Vitamin K'], 1),
      QuizQuestion('What orbits around the Earth?', ['Mars', 'The Moon', 'Saturn', 'Venus'], 1),
      QuizQuestion('Animals that eat only plants are called...', ['Carnivores', 'Herbivores', 'Omnivores', 'Insects'], 1),
      QuizQuestion('Animals that eat only meat are called...', ['Herbivores', 'Carnivores', 'Omnivores', 'Birds'], 1),
      QuizQuestion('Which state of matter has a fixed shape?', ['Gas', 'Solid', 'Liquid', 'Smoke'], 1),
      QuizQuestion('Which tool is used to look at distant stars?', ['Microscope', 'Telescope', 'Thermometer', 'Compass'], 1),
      QuizQuestion('Which tool is used to measure body temperature?', ['Barometer', 'Thermometer', 'Scale', 'Ruler'], 1),
      QuizQuestion('What protects our brain inside the head?', ['Ribs', 'Skull', 'Spine', 'Knee'], 1),
      QuizQuestion('Which part of a flower grows into a fruit?', ['Leaf', 'Ovary', 'Stem', 'Root'], 1),
      QuizQuestion('What is the main source of energy on Earth?', ['Moon', 'The Sun', 'Wind', 'Coal'], 1),
      QuizQuestion('Which gas do humans breathe out?', ['Oxygen', 'Carbon dioxide', 'Helium', 'Neon'], 1),
      QuizQuestion('How many legs do all insects have?', ['4', '6', '8', '10'], 1),
      QuizQuestion('Which metal is liquid at room temperature?', ['Iron', 'Mercury', 'Gold', 'Copper'], 1),
      QuizQuestion('What causes day and night on Earth?', ['Moon moving', 'Earth spinning', 'Clouds moving', 'Rain'], 1),
      QuizQuestion('Which planet is closest to the Sun?', ['Earth', 'Mercury', 'Mars', 'Saturn'], 1),
      QuizQuestion('What kind of energy comes from moving air?', ['Solar', 'Wind energy', 'Sound', 'Heat'], 1),
      QuizQuestion('Which nutrient helps build strong muscles?', ['Sugar', 'Protein', 'Salt', 'Oil'], 1),
      QuizQuestion('Which nutrient gives quick energy to play?', ['Carbohydrates', 'Water', 'Iron', 'Chalk'], 0),
      QuizQuestion('What do tadpoles grow into?', ['Fish', 'Frogs', 'Turtles', 'Snakes'], 1),
      QuizQuestion('Which gas fills party balloons so they float?', ['Oxygen', 'Helium', 'Steam', 'Smoke'], 1),
      QuizQuestion('What is formed when an object blocks light?', ['Rainbow', 'Shadow', 'Echo', 'Wave'], 1),
      QuizQuestion('Which sense organ helps us see colours?', ['Ears', 'Eyes', 'Nose', 'Tongue'], 1),
      QuizQuestion('What is the hard outer covering of a seed called?', ['Leaf', 'Seed coat', 'Root', 'Stem'], 1),
      QuizQuestion('Which animal breathes through gills?', ['Dog', 'Fish', 'Cat', 'Horse'], 1),
      QuizQuestion('What is a group of stars forming a pattern called?', ['Planet', 'Constellation', 'Comet', 'Orbit'], 1),
      QuizQuestion('Which rock is melted inside a volcano?', ['Sand', 'Lava', 'Chalk', 'Clay'], 1),
    ],

    GameMode.puzzle: [
      QuizQuestion('Pattern: 2, 4, 6, __', ['7', '8', '10', '12'], 1),
      QuizQuestion('Pattern: 5, 10, 15, __', ['18', '20', '25', '30'], 1),
      QuizQuestion('Pattern: 1, 3, 5, __', ['6', '7', '8', '9'], 1),
      QuizQuestion('Pattern: 10, 20, 30, __', ['35', '40', '50', '60'], 1),
      QuizQuestion('If 1 star = 2 points, 3 stars = ?', ['4', '6', '8', '9'], 1),
      QuizQuestion('Odd one out:', ['Apple', 'Banana', 'Carrot', 'Mango'], 2),
      QuizQuestion('Pattern: 3, 6, 9, __', ['10', '12', '15', '18'], 1),
      QuizQuestion('Odd one out:', ['Circle', 'Square', 'Triangle', 'Puppy'], 3),
      QuizQuestion('Pattern: 20, 18, 16, __', ['15', '14', '12', '10'], 1),
      QuizQuestion('Which comes next: A, B, C, __', ['E', 'D', 'F', 'G'], 1),
      QuizQuestion('Pattern: 4, 8, 12, __', ['14', '16', '18', '20'], 1),
      QuizQuestion('Pattern: 100, 90, 80, __', ['75', '70', '60', '50'], 1),
      QuizQuestion('Odd one out:', ['Car', 'Bus', 'Train', 'Banana'], 3),
      QuizQuestion('Odd one out:', ['Dog', 'Cat', 'Cow', 'Table'], 3),
      QuizQuestion('Pattern: 1, 2, 4, 8, __', ['10', '16', '12', '14'], 1),
      QuizQuestion('If 2 pens cost ₹10, 1 pen costs?', ['₹4', '₹5', '₹6', '₹8'], 1),
      QuizQuestion('Which is heavier: 1 kg cotton or 1 kg iron?', ['Cotton', 'Both equal', 'Iron', 'None'], 1),
      QuizQuestion('Pattern: Z, Y, X, __', ['V', 'W', 'U', 'T'], 1),
      QuizQuestion('How many months have 30 or more days?', ['10', '11', '12', '9'], 1),
      QuizQuestion('Pattern: 11, 22, 33, __', ['40', '44', '55', '66'], 1),
      QuizQuestion('Odd one out:', ['Sun', 'Moon', 'Star', 'Shoe'], 3),
      QuizQuestion('Odd one out:', ['Red', 'Blue', 'Green', 'Chair'], 3),
      QuizQuestion('What has hands and a face, but no arms or legs?', ['Robot', 'Clock', 'Doll', 'Tree'], 1),
      QuizQuestion('What gets wetter the more it dries?', ['Sponge', 'Towel', 'Paper', 'Cup'], 1),
      QuizQuestion('Pattern: 7, 14, 21, __', ['25', '28', '30', '35'], 1),
      QuizQuestion('Pattern: 50, 45, 40, __', ['30', '35', '25', '20'], 1),
      QuizQuestion('If you overtake the 2nd runner, what place are you in?', ['1st', '2nd', '3rd', '4th'], 1),
      QuizQuestion('How many sides do 2 triangles have in total?', ['5', '6', '7', '8'], 1),
      QuizQuestion('How many legs do 3 dogs have in total?', ['8', '12', '10', '16'], 1),
      QuizQuestion('Pattern: 9, 18, 27, __', ['32', '36', '40', '45'], 1),
      QuizQuestion('Odd one out:', ['Summer', 'Winter', 'Monsoon', 'Monday'], 3),
      QuizQuestion('Odd one out:', ['Piano', 'Guitar', 'Flute', 'Pencil'], 3),
      QuizQuestion('What has keys that open no locks?', ['Door', 'Piano', 'Box', 'Bag'], 1),
      QuizQuestion('Pattern: 2, 5, 8, 11, __', ['13', '14', '15', '16'], 1),
      QuizQuestion('Pattern: 30, 25, 20, 15, __', ['5', '10', '12', '0'], 1),
      QuizQuestion('Half of 50 plus 5 equals?', ['25', '30', '35', '20'], 1),
      QuizQuestion('Which number is missing: 6, __, 18, 24', ['10', '12', '14', '15'], 1),
      QuizQuestion('Odd one out:', ['Eagle', 'Parrot', 'Sparrow', 'Shark'], 3),
      QuizQuestion('Odd one out:', ['Milk', 'Juice', 'Water', 'Bread'], 3),
      QuizQuestion('Pattern: 1, 4, 9, 16, __', ['20', '25', '30', '36'], 1),
      QuizQuestion('If today is Monday, what day is after tomorrow?', ['Tuesday', 'Wednesday', 'Thursday', 'Sunday'], 1),
      QuizQuestion('How many corners does a cube have?', ['6', '8', '10', '12'], 1),
      QuizQuestion('Pattern: 12, 24, 36, __', ['42', '48', '50', '60'], 1),
      QuizQuestion('Which is smallest: 1/2, 1/4, or 1?', ['1/2', '1/4', '1', 'All equal'], 1),
      QuizQuestion('What goes up but never comes down?', ['Ball', 'Your Age', 'Balloon', 'Rain'], 1),
    ],

    GameMode.eco: [
      QuizQuestion('Where should plastic bottles go?', ['River', 'Recycle Bin', 'Road', 'Fire'], 1),
      QuizQuestion('How can we save water while brushing?', ['Keep tap open', 'Turn tap off', 'Use a hose', 'Waste it'], 1),
      QuizQuestion('Planting more trees gives us...', ['Clean air', 'More trash', 'Noise', 'Plastic'], 0),
      QuizQuestion('Best bag for grocery shopping?', ['Single-use plastic', 'Cloth bag', 'Trash bag', 'None'], 1),
      QuizQuestion('Turning off unused lights saves...', ['Electricity', 'Books', 'Shoes', 'Toys'], 0),
      QuizQuestion('Compost from fruit peels helps...', ['Soil & plants', 'Pollution', 'Traffic', 'Smoke'], 0),
      QuizQuestion('Walking or cycling short distances is...', ['Eco-friendly', 'Harmful', 'Noisy', 'Wasteful'], 0),
      QuizQuestion('Paper mostly comes from...', ['Trees', 'Metal', 'Glass', 'Sand'], 0),
      QuizQuestion('Throwing litter on streets causes...', ['Pollution', 'Rainbows', 'Stars', 'Snow'], 0),
      QuizQuestion('Reusable water bottles reduce...', ['Plastic waste', 'Sunlight', 'Oxygen', 'Wind'], 0),
      QuizQuestion('What do the 3 Rs stand for?', ['Run, Rest, Read', 'Reduce, Reuse, Recycle', 'Red, Rose, Rain', 'Ride, Row, Race'], 1),
      QuizQuestion('Which energy comes from the Sun?', ['Coal energy', 'Solar energy', 'Smoke energy', 'Noise energy'], 1),
      QuizQuestion('Wet waste like vegetable peels goes in which bin?', ['Blue bin', 'Green bin', 'Red bin', 'Black bin'], 1),
      QuizQuestion('Dry recyclable waste like paper & cans goes in...', ['Green bin', 'Blue bin', 'River', 'Garden'], 1),
      QuizQuestion('How should we water garden plants to save water?', ['Use a watering can', 'Leave hose running', 'Wash road', 'Waste buckets'], 0),
      QuizQuestion('What happens when we cut too many trees?', ['More shade', 'Loss of animal homes', 'Cleaner rivers', 'More rain'], 1),
      QuizQuestion('Old clothes that still fit can be...', ['Burned', 'Donated or reused', 'Thrown in river', 'Buried'], 1),
      QuizQuestion('Which transport creates zero smoke?', ['Old truck', 'Bicycle', 'Diesel bus', 'Scooter'], 1),
      QuizQuestion('Why should we protect honeybees?', ['They pollute air', 'They pollinate flowers', 'They eat trees', 'They make plastic'], 1),
      QuizQuestion('Using both sides of a notebook page saves...', ['Paper & trees', 'Plastic', 'Metal', 'Glass'], 0),
      QuizQuestion('What should we do with leaky taps at home?', ['Ignore them', 'Get them repaired', 'Open wider', 'Hide them'], 1),
      QuizQuestion('Rainwater harvesting helps us save...', ['Rainwater', 'Electricity', 'Plastic', 'Smoke'], 0),
      QuizQuestion('Which is better for a picnic?', ['Disposable plates', 'Reusable steel plates', 'Styrofoam', 'Plastic wrap'], 1),
      QuizQuestion('Smoke from factories and cars causes...', ['Air pollution', 'Clean breeze', 'Fresh water', 'Snowfall'], 0),
      QuizQuestion('Earth Day is celebrated every year on...', ['April 22', 'January 1', 'August 15', 'December 25'], 0),
      QuizQuestion('Which habit keeps our school clean?', ['Throwing wrappers down', 'Using dustbins', 'Breaking plants', 'Wasting chalk'], 1),
      QuizQuestion('How can we keep rivers and lakes clean?', ['Dump garbage', 'Never throw waste in water', 'Wash vehicles in river', 'Throw plastic'], 1),
      QuizQuestion('LED bulbs are good because they use...', ['More electricity', 'Less electricity', 'Water', 'Coal'], 1),
      QuizQuestion('Birds need trees for...', ['Driving cars', 'Building nests', 'Making plastic', 'Watching TV'], 1),
      QuizQuestion('What is the best gift for your birthday?', ['Plastic crackers', 'Planting a sapling', 'Wasting food', 'Tearing books'], 1),
      QuizQuestion('Leftover clean food should be...', ['Thrown in drain', 'Shared or stored safely', 'Wasted', 'Burned'], 1),
      QuizQuestion('Loud honking on roads causes...', ['Noise pollution', 'Clean air', 'More trees', 'Rain'], 0),
      QuizQuestion('Which material takes hundreds of years to decompose?', ['Banana peel', 'Plastic bag', 'Dry leaf', 'Paper'], 1),
      QuizQuestion('Which material decomposes quickly in soil?', ['Glass bottle', 'Fruit peel', 'Plastic toy', 'Tin can'], 1),
      QuizQuestion('Closing the fridge door quickly saves...', ['Electricity', 'Water', 'Paper', 'Soil'], 0),
      QuizQuestion('Public buses & metros help reduce...', ['Traffic & smoke', 'Trees', 'Parks', 'Clean air'], 0),
      QuizQuestion('Glass jars at home can be reused to store...', ['Spices & pulses', 'Smoke', 'Trash in rivers', 'Nothing'], 0),
      QuizQuestion('Who is responsible for keeping Earth green?', ['Only teachers', 'All of us', 'Only animals', 'Nobody'], 1),
      QuizQuestion('Solar panels on roofs make...', ['Clean electricity', 'Dirty smoke', 'Plastic waste', 'Noise'], 0),
      QuizQuestion('Taking shorter showers saves...', ['Water', 'Paper', 'Wood', 'Metal'], 0),
      QuizQuestion('Wild animals stay safest when we protect...', ['Forests', 'Shopping malls', 'Highways', 'Factories'], 0),
      QuizQuestion('Dry leaves in a park can be turned into...', ['Compost', 'Plastic', 'Smoke', 'Glass'], 0),
      QuizQuestion('Refusing plastic straws helps protect...', ['Sea turtles & fish', 'Cars', 'Buildings', 'Trains'], 0),
      QuizQuestion('Opening curtains in daytime lets us use...', ['Natural sunlight', 'More bulbs', 'Heaters', 'Batteries'], 0),
      QuizQuestion('Every small green habit helps make Earth...', ['Cleaner & healthier', 'Hotter', 'Dirtier', 'Noisier'], 0),
    ],
  };
}