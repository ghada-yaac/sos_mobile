import 'package:flutter/material.dart';
import '../widgets/boat_card.dart';

class BoatsScreen extends StatefulWidget {
  const BoatsScreen({Key? key}) : super(key: key);

  @override
  State<BoatsScreen> createState() => _BoatsScreenState();
}

class _BoatsScreenState extends State<BoatsScreen> {
  final List<Map<String, dynamic>> boats = [
    {
      'name': 'El Baraka',
      'code': 'Chalutier · ALG-2024-0451',
      'length': '12m',
      'capacity': '8',
      'outings': '24',
      'lastOuting': '10 Fév 2026',
    },
    {
      'name': 'Rais Hamidou',
      'code': 'Sardinier · ALG-2023-1287',
      'length': '18m',
      'capacity': '12',
      'outings': '56',
      'lastOuting': '11 Fév 2026',
    },
    {
      'name': 'Neptune',
      'code': 'Bateau de plaisance · ALG-2025-0098',
      'length': '8m',
      'capacity': '6',
      'outings': '6',
      'lastOuting': '8 Fév 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1B5D6F),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const Text(
                  'Mes Bateaux',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 28),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF17A2B8).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          // Boats List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: boats.length,
              itemBuilder: (context, index) {
                final boat = boats[index];
                return BoatCard(
                  name: boat['name'],
                  code: boat['code'],
                  length: boat['length'],
                  capacity: boat['capacity'],
                  outings: boat['outings'],
                  lastOuting: boat['lastOuting'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
