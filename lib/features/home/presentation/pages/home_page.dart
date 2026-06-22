import 'package:flutter/material.dart';
import '../../presentation/widgets/feature_card.dart';
import '../../../temperature/presentation/pages/temperature_page.dart';
import 'quick_convert_page.dart';
import 'history_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Temperature Pro',
    'Quick Convert',
    'History',
  ];

  final List<Widget> _pages = [
    HomeDashboard(),
    QuickConvertPage(),
    HistoryPage(),
  ];

  void _updateIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF6366F1),
            Color(0xFF8B5CF6),
            Color(0xFFEC4899),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(_titles[_selectedIndex]),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        drawer: Drawer(
          child: SafeArea(
            child: Column(
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFF8B5CF6),
                      ],
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      'Temperature Pro',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.home,
                  title: 'Home',
                  selected: _selectedIndex == 0,
                  onTap: () => _updateIndex(0),
                ),
                _buildDrawerItem(
                  icon: Icons.flash_on,
                  title: 'Quick Convert',
                  selected: _selectedIndex == 1,
                  onTap: () => _updateIndex(1),
                ),
                _buildDrawerItem(
                  icon: Icons.history,
                  title: 'History',
                  selected: _selectedIndex == 2,
                  onTap: () => _updateIndex(2),
                ),
                Divider(),
                _buildDrawerItem(
                  icon: Icons.swap_horiz,
                  title: 'Temperature Converter',
                  selected: false,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TemperaturePage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: IndexedStack(
            index: _selectedIndex,
            children: _pages,
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _updateIndex,
          backgroundColor: Colors.white.withValues(alpha: 0.92),
          selectedItemColor: Color(0xFF6366F1),
          unselectedItemColor: Color(0xFF94A3B8),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.flash_on),
              label: 'Quick',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: selected ? Color(0xFF6366F1) : Color(0xFF6B7280)),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? Color(0xFF111827) : Color(0xFF6B7280),
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: selected,
      onTap: onTap,
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Use the bottom navigation or drawer to switch between tools.',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView(
              children: [
                FeatureCard(
                  icon: '🔥',
                  title: 'Temperature Converter',
                  description: 'Convert between Celsius, Fahrenheit & Kelvin',
                  color: Color(0xFFFF6B6B),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TemperaturePage()),
                    );
                  },
                ),
                SizedBox(height: 20),
                FeatureCard(
                  icon: '⚡',
                  title: 'Quick Convert',
                  description: 'Fast presets for common temperatures',
                  color: Color(0xFF4ECDC4),
                  onTap: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Swipe or use bottom nav to Quick Convert')),
                    );
                  },
                ),
                SizedBox(height: 20),
                FeatureCard(
                  icon: '📊',
                  title: 'History',
                  description: 'Review your recent conversions',
                  color: Color(0xFFFFD93D),
                  onTap: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Use the History tab below')),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
