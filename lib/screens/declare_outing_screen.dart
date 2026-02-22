import 'package:flutter/material.dart';

class DeclareOutingScreen extends StatefulWidget {
  const DeclareOutingScreen({Key? key}) : super(key: key);

  @override
  State<DeclareOutingScreen> createState() => _DeclareOutingScreenState();
}

class _DeclareOutingScreenState extends State<DeclareOutingScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedBoat;
  String? _selectedDuration;
  String? _selectedZone;
  int _numberOfPeople = 5;

  final List<String> boats = ['El Baraka', 'Rais Hamidou', 'Neptune'];
  final List<String> durations = ['1h', '2h', '4h', '8h'];
  final List<String> zones = ['Zone côtière', 'Haute mer', 'Port'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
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
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Déclarer une sortie',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Enregistrez les détails de votre sortie en mer',
                          style: TextStyle(
                            color: Color(0xFFB0D4DB),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Form
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bateau
                  const Text(
                    'Bateau',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF17A2B8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      hint: const Text(
                        'Sélectionner un bateau',
                        style: TextStyle(color: Color(0xFF17A2B8)),
                      ),
                      value: _selectedBoat,
                      onChanged: (value) {
                        setState(() => _selectedBoat = value);
                      },
                      items: boats
                          .map((boat) => DropdownMenuItem(
                            value: boat,
                            child: Text(boat),
                          ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Date
                  const Text(
                    'Heure de départ',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF17A2B8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _dateController,
                      decoration: InputDecoration(
                        hintText: 'dd/mm/yyyy ~:~',
                        hintStyle: const TextStyle(color: Color(0xFF17A2B8)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        suffixIcon: const Icon(
                          Icons.calendar_today,
                          color: Color(0xFF17A2B8),
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Duration
                  const Text(
                    'Durée estimée',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF17A2B8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      hint: const Text(
                        'Sélectionner la durée',
                        style: TextStyle(color: Color(0xFF17A2B8)),
                      ),
                      value: _selectedDuration,
                      onChanged: (value) {
                        setState(() => _selectedDuration = value);
                      },
                      items: durations
                          .map((duration) => DropdownMenuItem(
                            value: duration,
                            child: Text(duration),
                          ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Zone
                  const Text(
                    'Zone maritime',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF17A2B8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      hint: const Text(
                        'Sélectionner la zone',
                        style: TextStyle(color: Color(0xFF17A2B8)),
                      ),
                      value: _selectedZone,
                      onChanged: (value) {
                        setState(() => _selectedZone = value);
                      },
                      items: zones
                          .map((zone) => DropdownMenuItem(
                            value: zone,
                            child: Text(zone),
                          ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Number of People
                  const Text(
                    'Nombre de personnes à bord',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF17A2B8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    child: Text(
                      'Ex: $_numberOfPeople',
                      style: const TextStyle(
                        color: Color(0xFF17A2B8),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Notes
                  const Text(
                    'Notes (optionnel)',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF4F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _notesController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Informations supplémentaires...',
                        hintStyle: const TextStyle(color: Color(0xFF999999)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF17A2B8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Déclarer la sortie',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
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
