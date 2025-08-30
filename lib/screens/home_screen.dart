import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'scan_screen.dart';
import 'chatbot_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  final String language;

  const HomeScreen({Key? key, required this.username, required this.language}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // List of pages for navigation
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _HomeContent(username: widget.username),
      ScanScreen(language: widget.language),
      ChatbotScreen(language: widget.language),
      SettingsScreen(username: widget.username),
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onLogout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  void showPlantDialog(Map<String, dynamic> plant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFFECFDF5),
        title: Text(
          plant['name'],
          style: const TextStyle(color: Color(0xFF234823), fontWeight: FontWeight.bold, fontSize: 20),
        ),
        content: SingleChildScrollView(
          child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.public, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Region',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['region']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.star, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Feature',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['feature']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.healing, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Medicinal',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['medicinal']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.emoji_people, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Cultural',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['cultural']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.eco, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Environmental',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['environmental']),
              ),
            ],
          ),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF234823),
        selectedItemColor: Color(0xFFD3D3D3),
        unselectedItemColor: Color(0xFFD3D3D3),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/images/leaf.png'), size: 26),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "Scan Leaf"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: "ChatBot"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}

// Animated Background
class _AnimatedBackground extends StatefulWidget {
  const _AnimatedBackground({Key? key}) : super(key: key);
  @override
  State<_AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<_AnimatedBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        final t = _controller.value;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(const Color(0xFFE0FFC2), const Color(0xFFF9CF5D), 0.25 + 0.25 * math.sin(t * 2 * math.pi))!,
                Color.lerp(const Color(0xFFE0FFC2), const Color(0xFFFFF176), 0.10 + 0.10 * math.cos(t * 2 * math.pi))!,
                Color.lerp(const Color(0xFFE0FFC2), const Color(0xFF234823), 0.10 + 0.10 * math.cos(t * 2 * math.pi))!,
              ],
            ),
          ),
        );
      },
    );
  }
}

// Shimmer Reminder Card
class _ShimmerReminderCard extends StatefulWidget {
  final String reminder;
  const _ShimmerReminderCard({required this.reminder, Key? key}) : super(key: key);
  @override
  State<_ShimmerReminderCard> createState() => _ShimmerReminderCardState();
}

class _ShimmerReminderCardState extends State<_ShimmerReminderCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shimmer = 0.5 + 0.5 * math.sin(_controller.value * 2 * math.pi);
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) => Opacity(
        opacity: 0.85 + 0.15 * shimmer,
        child: Card(
          color: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFF234823), width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Icon(Icons.notifications_active, color: Color(0xFF234823)),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    widget.reminder,
                    style: TextStyle(
                      color: Color(0xFF234823),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Montserrat',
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

// Home content widget containing the original home screen content
class _HomeContent extends StatefulWidget {
  final String username;

  const _HomeContent({Key? key, required this.username}) : super(key: key);

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  final List<String> reminders = [
    'Water your plants today',
    'Check sunlight for indoor plants',
    'Fertilize once a week',
  ];

  final List<Map<String, dynamic>> plants = [
    {
      'name': 'Neem\n(Azadirachta indica)',
      'region': 'Pan-India, especially dry tropical regions',
      'feature': 'Known as "The Village Pharmacy"',
      'medicinal': 'Leaves, bark, and oil have antibacterial, antifungal, and antiviral properties. Used in Ayurveda to treat skin diseases, fever, and infections.',
      'cultural': 'Considered sacred in Indian tradition; leaves are hung at entrances during festivals',
      'environmental': 'Acts as a natural air purifier and pesticide',
      'color': Color(0xFFB2F2BB),
      'icon': Icons.local_florist,
    },
    {
      'name': 'Brahma Kamal\n(Saussurea obvallata)',
      'region': 'Himalayan region (Uttarakhand, Himachal Pradesh, Sikkim)',
      'feature': 'Blooms only at night, once a year',
      'medicinal': 'Used in traditional Tibetan medicine for healing wounds and treating infections',
      'cultural': 'Sacred to Hindus; associated with Lord Shiva. Often offered at Kedarnath and Badrinath temples',
      'environmental': 'Rare and endangered due to habitat loss',
      'color': Color(0xFFFFC1CC),
      'icon': Icons.spa,
    },
    {
      'name': 'Sandalwood\n(Santalum album)',
      'region': 'Karnataka, Tamil Nadu, Kerala',
      'feature': 'Aromatic heartwood used for perfumes and rituals',
      'medicinal': 'Sandalwood paste soothes the skin and treats acne and rashes',
      'cultural': 'One of the most expensive woods in the world, widely exported',
      'environmental': 'Protected species due to overexploitation and smuggling',
      'color': Color(0xFFA7C7E7),
      'icon': Icons.forest,
    },
    {
      'name': 'Touch-me-not\n(Mimosa pudica)',
      'region': 'Tropical and subtropical parts of India',
      'feature': 'Leaflets fold inward when touched',
      'medicinal': 'Used in Ayurvedic remedies for piles, wounds, and diarrhea',
      'cultural': 'Classic example in plant behavior studies',
      'environmental': 'Reopens leaves after a few minutes when untouched',
      'color': Color(0xFFFFFFB3),
      'icon': Icons.nature,
    },
    {
      'name': 'Rudraksha Tree\n(Elaeocarpus ganitrus)',
      'region': 'Himalayan foothills, Nepal, and parts of South India',
      'feature': 'Produces sacred Rudraksha beads used in meditation',
      'medicinal': 'Beads are believed to reduce stress and balance blood pressure',
      'cultural': 'Worn by sages and spiritual seekers; associated with Lord Shiva',
      'environmental': 'Beads have natural holes and distinct faces (mukhis), each with unique significance',
      'color': Color(0xFFE0BBE4),
      'icon': Icons.brightness_1,
    },
    {
      'name': 'Flame of the Forest\n(Butea monosperma)',
      'region': 'Central and northern India',
      'feature': 'Known for bright orange-red flowers that resemble flames',
      'medicinal': 'Bark and flowers are used to treat dysentery, ulcers, and inflammation',
      'cultural': 'Flowers are used in Holi festivals (natural color). Also known as Palash or Tesu',
      'environmental': 'Attracts pollinators like birds and bees; helps maintain biodiversity',
      'color': Color(0xFFFFE0B2),
      'icon': Icons.local_fire_department,
    },
  ];

  void _onLogout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _AnimatedBackground(),
        SafeArea(
          child: Column(
            children: [
              // Custom Header
              Container(
                padding: const EdgeInsets.all(16.0),
                color: Color(0xFF234823),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/logo.jpeg',
                          height: 32,
                          width: 32,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'LeafLens',
                          style: TextStyle(
                            color: Color(0xFFD3D3D3),
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFE0FFC2),
                child: Text(
                            widget.username[0].toUpperCase(),
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.logout, color: Colors.black87),
                          onPressed: () => _onLogout(context),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // Reminders
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16.0),
                height: 100,  // Increased height
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  itemCount: reminders.length,
                  itemBuilder: (context, index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8.0),
                    width: 280,  // Fixed width for cards
                    child: Card(
                      elevation: 4,
                      color: Color(0xFFE0FFC2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                        side: BorderSide(color: Color(0xFF81C784), width: 1.5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                  children: [
                            Icon(
                              Icons.notifications_active,
                              color: Colors.black87,
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                reminders[index],
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Montserrat',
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

              // Plants Grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  ),
                  itemCount: plants.length,
                  itemBuilder: (context, index) {
                    final plant = plants[index];
                    final bool isEven = index % 2 == 0;
                    final Color altColor = isEven
                        ? plant['color']
                        : plant['color'].withOpacity(0.7).withGreen((plant['color'].green + 60).clamp(0, 255));
                    return GestureDetector(
                      onTap: () => showPlantDialog(plant),
                      child: Container(
                        decoration: BoxDecoration(
                          color: altColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Color(0xFF808000),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 10,
                              spreadRadius: 2,
                              offset: Offset(2, 6),
                            ),
                            BoxShadow(
                              color: Color(0xFF234823).withOpacity(0.15),
                              blurRadius: 20,
                              spreadRadius: 4,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(plant['icon'], size: 40, color: Color(0xFFFFF9C4)),
                            const SizedBox(height: 8),
                            Text(
                              plant['name'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Montserrat',
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void showPlantDialog(Map<String, dynamic> plant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFFECFDF5),
        title: Text(
          plant['name'],
          style: const TextStyle(color: Color(0xFF234823), fontWeight: FontWeight.bold, fontSize: 20),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.public, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Region',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['region']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.star, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Feature',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['feature']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.healing, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Medicinal',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['medicinal']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.emoji_people, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Cultural',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['cultural']),
              ),
              Divider(),
              Row(
                children: [
                  Icon(Icons.eco, color: Color(0xFF234823)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Environmental',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF234823)),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 32.0, bottom: 8.0),
                child: Text(plant['environmental']),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
          );
  }
} 