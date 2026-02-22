import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/boats_screen.dart';
import 'screens/declare_outing_screen.dart';
import 'screens/sos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maritime App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF17A2B8),
          brightness: Brightness.light,
        ),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const BoatsScreen(),
    const SOSScreen(),
    const DeclareOutingScreen(),
  ];

  void _onBottomNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1B4D5C),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color(0xFF7DB9C7),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_boat),
            label: 'Bateaux',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.warning), label: 'SOS'),

          BottomNavigationBarItem(icon: Icon(Icons.send), label: 'Sortie'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'Météo'),
        ],
      ),
    );
  }
}
