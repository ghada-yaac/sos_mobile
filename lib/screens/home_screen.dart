import 'package:flutter/material.dart';
import '../widgets/maritime_header.dart';
import '../widgets/weather_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/quick_actions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const MariTimeHeader(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const WeatherCard(),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StatsCard(
                        icon: Icons.anchor,
                        number: '3',
                        label: 'Bateaux enregistrés',
                        color: Color(0xFF17A2B8),
                      ),
                      StatsCard(
                        icon: Icons.directions_boat,
                        number: '12',
                        label: 'Sorties ce mois',
                        color: Color(0xFF17A2B8),
                      ),
                      StatsCard(
                        icon: Icons.warning,
                        number: '0',
                        label: 'Alertes récentes',
                        color: Color(0xFFFFA500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Actions rapides',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B4D5C),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const QuickActions(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
