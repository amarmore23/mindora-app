
import 'package:flutter/material.dart';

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

  final String ageGroup;
  final int difficultyLevel;
  final int starsReward;

  const GameItem({
    required this.title,
    required this.subtitle,
    required this.infoTip,
    required this.icon,
    required this.colors,
    required this.mode,
    this.ageGroup = '1-5',
    this.difficultyLevel = 1,
    this.starsReward = 10,
  });
}
