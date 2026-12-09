
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const purple = Color(0xFF44218A);
const background = Color(0xFFF7F6FC);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  bool flutterSaved = false;
  bool cSaved = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mon, 7 Dec',
                            style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 5),
                        Text(
                          'Hello, Alex!',
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('Ready to learn something new?'),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFFE4DDF5),
                    child: Icon(Icons.person, color: purple, size: 35),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Search bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search courses...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Featured course
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF302064),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'FEATURED COURSE',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Master Flutter Development',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Build beautiful mobile apps from scratch.',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Continue learning'),
                    ),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.flutter_dash,
                        color: Color(0xFF54C5F8),
                        size: 55,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Explore categories
              sectionTitle('Explore categories'),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 15,
                children: [
                  category(
                    Icons.code,
                    'Programming',
                    const Color(0xFFE9E3FA),
                    purple,
                  ),
                  category(
                    Icons.storage,
                    'Data',
                    const Color(0xFFE2EEFC),
                    Colors.blue,
                  ),
                  category(
                    Icons.psychology,
                    'AI & ML',
                    const Color(0xFFFFEEDD),
                    Colors.orange,
                  ),
                  category(
                    Icons.cloud,
                    'Cloud',
                    const Color(0xFFE2F5E9),
                    Colors.green,
                  ),
                  category(
                    Icons.security,
                    'Security',
                    const Color(0xFFF9E4EF),
                    Colors.pink,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Continue learning
              sectionTitle('Continue learning'),

              const SizedBox(height: 15),

              courseCard(
                title: 'Flutter for Beginners',
                lessons: '12 of 20 lessons completed',
                progress: 0.60,
                icon: Icons.flutter_dash,
                iconColor: Colors.lightBlue,
                saved: flutterSaved,
                onTap: () {
                  setState(() {
                    flutterSaved = !flutterSaved;
                  });
                },
              ),

              const SizedBox(height: 12),

              courseCard(
                title: 'Programming in C',
                lessons: '5 of 15 lessons completed',
                progress: 0.33,
                icon: Icons.code,
                iconColor: Colors.blueGrey,
                saved: cSaved,
                onTap: () {
                  setState(() {
                    cSaved = !cSaved;
                  });
                },
              ),

              const SizedBox(height: 25),

              // Upcoming event
              sectionTitle('Upcoming event'),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECE5FA),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.calendar_month,
                        color: purple,
                        size: 35,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Flutter Study Group',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text('Wed, 9 Dec - 14:00'),
                          Text('Online learning session'),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Daily learning tip
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFECE5FA),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DAILY LEARNING TIP',
                      style: TextStyle(
                        color: purple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Practice a little every day. Consistency '
                      'helps you become a better programmer.',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Section heading
  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Category item
  Widget category(
    IconData icon,
    String name,
    Color bgColor,
    Color iconColor,
  ) {
    return SizedBox(
      width: 65,
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconColor, size: 27),
          ),
          const SizedBox(height: 7),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  // Course card
  Widget courseCard({
    required String title,
    required String lessons,
    required double progress,
    required IconData icon,
    required Color iconColor,
    required bool saved,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              color: const Color(0xFFF0EFF6),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconColor, size: 38),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  lessons,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        color: purple,
                        backgroundColor: Colors.grey.shade200,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: onTap,
            icon: Icon(
              saved ? Icons.bookmark : Icons.bookmark_border,
              color: purple,
            ),
          ),
        ],
      ),
    );
  }
}
