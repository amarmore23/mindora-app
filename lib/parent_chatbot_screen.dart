import 'package:flutter/material.dart';

class ParentChatbotScreen extends StatefulWidget {
  const ParentChatbotScreen({super.key});

  @override
  State<ParentChatbotScreen> createState() => _ParentChatbotScreenState();
}

class _ParentChatbotScreenState extends State<ParentChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isParentVerified = false;
  final TextEditingController _gateController = TextEditingController();
  String? _gateError;

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text:
      'Namaste! Main Mindora Parent Assistant hoon.\n\nAap mujhse apne bache ki learning, screen time, age-wise activities, focus, ya Mindora games ke baare mein koi bhi sawaal pooch sakte hain.',
      isUser: false,
    ),
  ];

  final List<String> _quickQuestions = const [
    'Screen time kitna hona chahiye?',
    '1–5 saal ke bache ko kaise sikhayein?',
    '6–10 saal ke liye best activities?',
    'Bache ka focus kaise badhayein?',
    'Mindora mein kaunse games hain?',
  ];

  void _verifyParent() {
    if (_gateController.text.trim() == '12') {
      setState(() {
        _isParentVerified = true;
        _gateError = null;
      });
    } else {
      setState(() {
        _gateError = 'Sahi jawab likhein (7 + 5 = 12)';
      });
    }
  }

  void _sendMessage([String? presetText]) {
    final text = (presetText ?? _controller.text).trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _messages.add(_ChatMessage(text: _generateReply(text), isUser: false));
    });

    if (presetText == null) {
      _controller.clear();
    }

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _generateReply(String query) {
    final q = query.toLowerCase();

    if (q.contains('screen') || q.contains('mobile') || q.contains('phone') || q.contains('time')) {
      return '📱 **Screen Time Guide:**\n'
          '• **1–5 saal:** Din mein 20–30 minute se zyada screen na dein, aur saath baith kar interactive games khelayein.\n'
          '• **6–10 saal:** 45–60 minute educational screen time kaafi hai.\n'
          '• Sone se 1 ghanta pehle phone/tablet band rakhein.';
    }

    if (q.contains('1') || q.contains('2') || q.contains('3') || q.contains('4') || q.contains('5') || q.contains('little') || q.contains('chote') || q.contains('chhote')) {
      return '🧸 **Little Learners (1–5 Years) Tips:**\n'
          '• Chhote bache rang, awaaz aur shapes se sabse jaldi seekhte hain.\n'
          '• Roz 10–15 minute **Colour Match**, **Shape Fun**, aur **Animal World** khelayein.\n'
          '• Har sahi jawab par unhe taali ya star dekar encourage karein.';
    }

    if (q.contains('6') || q.contains('7') || q.contains('8') || q.contains('9') || q.contains('10') || q.contains('junior') || q.contains('bade')) {
      return '🚀 **Junior Explorers (6–10 Years) Tips:**\n'
          '• Is age mein logical thinking aur curiosity badhti hai.\n'
          '• **Maths Challenge**, **Logic Puzzles**, aur **Science Lab** roz 1–2 rounds karayein.\n'
          '• Unse poochein ki unhone aaj kya naya seekha — isse confidence badhta hai.';
    }

    if (q.contains('focus') || q.contains('dhyan') || q.contains('padhai') || q.contains('study') || q.contains('concentrat')) {
      return '🎯 **Bache Ka Focus Badhane Ke Tarike:**\n'
          '• Ek baar mein sirf 10–15 minute ka chhota task dein.\n'
          '• Khel-khel mein seekhne dein (jaise counting ya spelling quiz).\n'
          '• Har chhoti achievement par praise karein, comparison bilkul na karein.';
    }

    if (q.contains('game') || q.contains('mindora') || q.contains('app') || q.contains('kya he') || q.contains('kya hai')) {
      return '✨ **Mindora App Mein Kya Hai?**\n'
          '• **Little Learners (1–5 yrs):** Colour Match, Shape Fun, Animal World, Counting 1–10, Drawing Pad, Pair Match.\n'
          '• **Junior Explorers (6–10 yrs):** Maths Challenge, Word & Spelling, Smart Quiz, Science Lab, Logic Puzzles, Eco Hero.\n'
          '• Har round jeetne par bache ko stars milte hain.';
    }

    if (q.contains('gussa') || q.contains('zid') || q.contains('tantrum') || q.contains('behaviour') || q.contains('behavior')) {
      return '💛 **Zid Ya Gusse Ko Handle Karne Ke Tips:**\n'
          '• Bache ke gusse ke waqt shant rahein aur unhe 2 options dein (jaise "Pehle Drawing Pad kheloge ya Animal World?").\n'
          '• Routine fixed rakhein taaki unhe pata ho ki kab khelna hai aur kab padhna hai.';
    }

    return '💡 **Parent Tip:**\n'
        'Aapke sawaal ke liye sabse achha tareeka hai ki bache ki age ke hisaab se roz 15–20 minute interactive learning rakhein.\n\n'
        'Aap in topics par aur detail pooch sakte hain:\n'
        '• **Screen time** kitna rakhein?\n'
        '• **1–5 saal** ya **6–10 saal** ke bache ki learning\n'
        '• Bache ka **focus** kaise badhayein?\n'
        '• **Mindora games** ka use kaise karein?';
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _gateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF312E81),
              Color(0xFF5B21B6),
              Color(0xFFEDE9FE),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: !_isParentVerified ? _buildParentGate() : _buildChatUI(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildParentGate() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x441E1B4B),
              offset: Offset(0, 8),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF4338CA)),
              ),
            ),
            const CircleAvatar(
              radius: 34,
              backgroundColor: Color(0xFFEDE9FE),
              child: Icon(
                Icons.family_restroom_rounded,
                size: 38,
                color: Color(0xFF5B21B6),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Parents Only Zone',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E1B4B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Aage badhne ke liye chhota sa sawaal solve karein:\n7 + 5 = ?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF475569),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _gateController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Jawab likhein',
                errorText: _gateError,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onSubmitted: (_) => _verifyParent(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _verifyParent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B21B6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'OPEN PARENT ASSISTANT',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatUI() {
    return Column(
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
                  onTap: () => Navigator.pop(context),
                  child: const SizedBox(
                    width: 42,
                    height: 42,
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFF4C1D95),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Parent Assistant',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'ASK ABOUT KIDS LEARNING & GROWTH',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const CircleAvatar(
                backgroundColor: Color(0xFFFFD426),
                child: Icon(
                  Icons.support_agent_rounded,
                  color: Color(0xFF1E1B4B),
                ),
              ),
            ],
          ),
        ),

        // Quick question chips
        SizedBox(
          height: 42,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _quickQuestions.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final q = _quickQuestions[index];
              return ActionChip(
                backgroundColor: Colors.white,
                label: Text(
                  q,
                  style: const TextStyle(
                    color: Color(0xFF4C1D95),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                onPressed: () => _sendMessage(q),
              );
            },
          ),
        ),
        const SizedBox(height: 8),

        // Chat messages list
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(24),
            ),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment:
                  msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    constraints: const BoxConstraints(maxWidth: 310),
                    decoration: BoxDecoration(
                      color: msg.isUser
                          ? const Color(0xFF5B21B6)
                          : const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      msg.text,
                      style: TextStyle(
                        color: msg.isUser
                            ? Colors.white
                            : const Color(0xFF1E1B4B),
                        fontSize: 13.5,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Input box
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendMessage(),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Apne bache ke baare mein sawaal likhein...',
                    hintStyle: const TextStyle(fontSize: 13),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: const Color(0xFFFFB83F),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => _sendMessage(),
                  child: const SizedBox(
                    width: 48,
                    height: 48,
                    child: Icon(
                      Icons.send_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({
    required this.text,
    required this.isUser,
  });
}