import 'package:flutter/material.dart';

const Color kBlue = Color(0xFF2979FF);

// ── Class riêng cho Exercise ──
class ExerciseItem {
  final IconData icon;
  final Color color;
  final String title;
  final String count;
  const ExerciseItem(this.icon, this.color, this.title, this.count);
}

class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});
  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  int _feelIndex = 0;
  int _navIndex  = 0;

  final _feels = const [
    {'emoji': '😢', 'label': 'Bad'},
    {'emoji': '😐', 'label': 'Fine'},
    {'emoji': '🙂', 'label': 'Well'},
    {'emoji': '😄', 'label': 'Excellent'},
  ];

  final _exercises = const [
    ExerciseItem(Icons.favorite, Color(0xFFFF7043), 'Speaking Skillz', '16 Exercises'),
    ExerciseItem(Icons.person,   Color(0xFF43A047), 'Reading Skills',  '8 Exercises'),
    ExerciseItem(Icons.star,     Color(0xFFE91E63), 'Writing Skills',  '20 Exercises'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          // ══ BLUE HEADER ══
          Container(
            color: kBlue,
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Hi + Bell
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hi, Nhân!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('23 Jan, 2021',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Search bar
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.white70, size: 18),
                      SizedBox(width: 8),
                      Text('Search',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // How do you feel?
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('How do you feel?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.white70),
                  ],
                ),
                const SizedBox(height: 10),

                // Feel buttons
                Row(
                  children: List.generate(_feels.length, (i) {
                    final selected = _feelIndex == i;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _feelIndex = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white.withOpacity(0.3)
                                : Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? Colors.white.withOpacity(0.8)
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _feels[i]['emoji']!,
                                style: const TextStyle(fontSize: 24),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _feels[i]['label']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),

              ],
            ),
          ),

          // ══ WHITE BODY ══
          Expanded(
            child: Container(
              color: const Color(0xFFF5F6FA),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEBEBF0)),
                  ),
                  child: Column(
                    children: [

                      // Exercises header
                      const Padding(
                        padding: EdgeInsets.fromLTRB(14, 12, 14, 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Exercises',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Icon(Icons.more_horiz, color: Colors.grey),
                          ],
                        ),
                      ),

                      // Exercise items
                      ..._exercises.map(
                            (ex) => ListTile(
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: ex.color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              ex.icon,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                          title: Text(
                            ex.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          subtitle: Text(
                            ex.count,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.more_horiz,
                            color: Colors.grey,
                            size: 18,
                          ),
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

      // ══ BottomNavigationBar ══
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        selectedItemColor: kBlue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}