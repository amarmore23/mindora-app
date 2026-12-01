import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class KidVideoItem {
  final String title;
  final String topic;
  final String duration;
  final String summary;
  final String videoUrl;
  final IconData icon;
  final List<Color> colors;
  final Color lipColor;

  const KidVideoItem({
    required this.title,
    required this.topic,
    required this.duration,
    required this.summary,
    required this.videoUrl,
    required this.icon,
    required this.colors,
    required this.lipColor,
  });
}

class KidsVideosScreen extends StatefulWidget {
  final bool isLittleLearners;

  const KidsVideosScreen({
    super.key,
    required this.isLittleLearners,
  });

  @override
  State<KidsVideosScreen> createState() => _KidsVideosScreenState();
}

class _KidsVideosScreenState extends State<KidsVideosScreen> {
  final Set<int> _watchedIndices = {};
  int _earnedStars = 0;

  List<KidVideoItem> get _videos {
    if (widget.isLittleLearners) {
      return const [
        KidVideoItem(
          title: 'Colours Fun Video',
          topic: 'COLOURS',
          duration: '02:30',
          summary: 'Spot bright red, sunny yellow, sky blue & green around you!',
          videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
          icon: Icons.palette_rounded,
          colors: [Color(0xFFFF85A1), Color(0xFFE11D48)],
          lipColor: Color(0xFF9F1239),
        ),
        KidVideoItem(
          title: 'Shapes Adventure',
          topic: 'SHAPES',
          duration: '03:00',
          summary: 'Learn circles, triangles, squares & stars with playful toys.',
          videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
          icon: Icons.category_rounded,
          colors: [Color(0xFF56C8FF), Color(0xFF0284C7)],
          lipColor: Color(0xFF075985),
        ),
        KidVideoItem(
          title: 'Counting 1–10 Fun',
          topic: 'COUNTING',
          duration: '02:45',
          summary: 'Count happy stars, bouncy balls & cute friends from 1 to 10.',
          videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
          icon: Icons.looks_one_rounded,
          colors: [Color(0xFF4ADE80), Color(0xFF059669)],
          lipColor: Color(0xFF065F46),
        ),
      ];
    }

    return const [
      KidVideoItem(
        title: 'Fun Maths Tricks',
        topic: 'MATHS',
        duration: '04:10',
        summary: 'Smart shortcuts for addition, subtraction & quick tables.',
        videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoy.mp4',
        icon: Icons.calculate_rounded,
        colors: [Color(0xFF60A5FA), Color(0xFF2563EB)],
        lipColor: Color(0xFF1E40AF),
      ),
      KidVideoItem(
        title: 'Science & Earth',
        topic: 'SCIENCE',
        duration: '04:40',
        summary: 'Explore day & night, weather magic, and how our planet works.',
        videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
        icon: Icons.public_rounded,
        colors: [Color(0xFF34D399), Color(0xFF047857)],
        lipColor: Color(0xFF065F46),
      ),
      KidVideoItem(
        title: 'Eco Hero Habits',
        topic: 'ECO HERO',
        duration: '03:20',
        summary: 'Save water, recycle smartly & protect green spaces every day.',
        videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
        icon: Icons.eco_rounded,
        colors: [Color(0xFFA3E635), Color(0xFF4D7C0F)],
        lipColor: Color(0xFF365314),
      ),
    ];
  }

  Future<void> _openVideoLesson(int index, KidVideoItem item) async {
    final alreadyWatched = _watchedIndices.contains(index);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return _OnlineVideoPlayerSheet(
          item: item,
          alreadyWatched: alreadyWatched,
          onCompleteLesson: () {
            setState(() {
              if (!_watchedIndices.contains(index)) {
                _watchedIndices.add(index);
                _earnedStars += 10;
              }
            });
            Navigator.pop(sheetContext);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                behavior: SnackBarBehavior.floating,
                content: Text(
                  alreadyWatched
                      ? 'Replayed "${item.title}"!'
                      : 'Completed "${item.title}" — +10 Stars!',
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final heading = widget.isLittleLearners
        ? 'Learning Videos (1–5 Yrs)'
        : 'Learning Videos (6–10 Yrs)';
    final ageTag = widget.isLittleLearners
        ? 'LITTLE LEARNERS • FUN & PLAYFUL'
        : 'JUNIOR EXPLORERS • SMART DISCOVERY';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.pop(context, _earnedStars);
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF5B21B6),
                Color(0xFF7C3AED),
                Color(0xFFC4B5FD),
              ],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Row(
                        children: [
                          Material(
                            color: Colors.white,
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.pop(context, _earnedStars),
                              child: const SizedBox(
                                width: 44,
                                height: 44,
                                child: Icon(
                                  Icons.arrow_back_rounded,
                                  color: Color(0xFF4C1D95),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              heading,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFFFFD166),
                                width: 2,
                              ),
                            ),
                            child: Text(
                              '⭐ $_earnedStars',
                              style: const TextStyle(
                                color: Color(0xFFB45309),
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.55),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              ageTag,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                              ),
                            ),
                            Text(
                              '${_watchedIndices.length}/${_videos.length} DONE',
                              style: const TextStyle(
                                color: Color(0xFFFEF08A),
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 22),
                        itemCount: _videos.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final item = _videos[index];
                          final isDone = _watchedIndices.contains(index);

                          return Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white,
                                  Color(0xFFF5F0FF),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: item.lipColor.withValues(alpha: 0.45),
                                  offset: const Offset(0, 6),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(21),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(21),
                                onTap: () => _openVideoLesson(index, item),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 56,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: item.colors,
                                          ),
                                          borderRadius:
                                          BorderRadius.circular(18),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2.5,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: item.lipColor,
                                              offset: const Offset(0, 4),
                                              blurRadius: 0,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          item.icon,
                                          color: Colors.white,
                                          size: 28,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFF24194A),
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              item.summary,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: Color(0xFF67588C),
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Row(
                                              children: [
                                                Container(
                                                  padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 3,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                        0xFFEDE9FE),
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        10),
                                                  ),
                                                  child: Text(
                                                    '${item.topic} • ${item.duration}',
                                                    style: const TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                      FontWeight.w900,
                                                      color: Color(0xFF5B21B6),
                                                    ),
                                                  ),
                                                ),
                                                if (isDone) ...[
                                                  const SizedBox(width: 8),
                                                  Container(
                                                    padding:
                                                    const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 8,
                                                      vertical: 3,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xFFDCFCE7),
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          10),
                                                    ),
                                                    child: const Text(
                                                      '✓ +10 ⭐',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                        FontWeight.w900,
                                                        color: Color(
                                                            0xFF15803D),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        isDone
                                            ? Icons.check_circle_rounded
                                            : Icons.play_circle_fill_rounded,
                                        color: isDone
                                            ? const Color(0xFF16A34A)
                                            : item.colors.last,
                                        size: 34,
                                      ),
                                    ],
                                  ),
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
            ),
          ),
        ),
      ),
    );
  }
}

class _OnlineVideoPlayerSheet extends StatefulWidget {
  final KidVideoItem item;
  final bool alreadyWatched;
  final VoidCallback onCompleteLesson;

  const _OnlineVideoPlayerSheet({
    required this.item,
    required this.alreadyWatched,
    required this.onCompleteLesson,
  });

  @override
  State<_OnlineVideoPlayerSheet> createState() =>
      _OnlineVideoPlayerSheetState();
}

class _OnlineVideoPlayerSheetState extends State<_OnlineVideoPlayerSheet> {
  late final VideoPlayerController _controller;
  bool _isReady = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.item.videoUrl),
    )..initialize().then((_) {
      if (!mounted) return;
      setState(() {
        _isReady = true;
      });
      _controller.play();
    }).catchError((_) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = _isReady && _controller.value.isPlaying;

    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Color(0xFFF3EEFF),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white,
          width: 3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x553B2378),
            offset: Offset(0, 8),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 46,
            height: 5,
            decoration: BoxDecoration(
              color: const Color(0xFFD6C7F7),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            height: 195,
            decoration: BoxDecoration(
              color: const Color(0xFF1E1638),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.item.lipColor,
                  offset: const Offset(0, 6),
                  blurRadius: 0,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: _hasError
                  ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Video load nahi ho paaya. Internet check karein ya try again karein.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              )
                  : _isReady
                  ? Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _controller.value.size.width,
                        height: _controller.value.size.height,
                        child: VideoPlayer(_controller),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 10,
                    child: Material(
                      color: Colors.black.withValues(alpha: 0.55),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          setState(() {
                            if (_controller.value.isPlaying) {
                              _controller.pause();
                            } else {
                              _controller.play();
                            }
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
                  : const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            widget.item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF281D4D),
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.item.summary,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF63538A),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: widget.onCompleteLesson,
              icon: Icon(
                widget.alreadyWatched
                    ? Icons.replay_rounded
                    : Icons.check_circle_rounded,
              ),
              label: Text(
                widget.alreadyWatched
                    ? 'WATCH AGAIN'
                    : 'COMPLETE LESSON (+10 ⭐)',
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.alreadyWatched
                    ? const Color(0xFF7C3AED)
                    : const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}