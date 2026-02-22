import 'package:flutter/material.dart';

class SOSScreen extends StatelessWidget {
  const SOSScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE74C3C),
        elevation: 0,
        title: const Text('Alerte SOS'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Warning Banner
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEBEE),
                  border: Border.all(color: const Color(0xFFE74C3C), width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: const [
                    Icon(Icons.warning, color: Color(0xFFE74C3C), size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Une alerte SOS doit être utilisée en cas d\'urgence uniquement',
                        style: TextStyle(
                          color: Color(0xFFE74C3C),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Emergency Button
              Center(
                child: GestureDetector(
                  onTap: () {
                    _showSOSConfirmation(context);
                  },
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE74C3C),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE74C3C).withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.warning, color: Colors.white, size: 48),
                        SizedBox(height: 8),
                        Text(
                          'APPEL\nSOS',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Information
              const Text(
                'Numéros d\'urgence',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4D5C),
                ),
              ),
              const SizedBox(height: 16),
              _buildEmergencyNumber('Garde côtière', '+216 71 562 562', Icons.phone),
              const SizedBox(height: 12),
              _buildEmergencyNumber('Police maritime', '+216 71 563 563', Icons.phone),
              const SizedBox(height: 12),
              _buildEmergencyNumber('Pompiers', '15', Icons.phone),
              const SizedBox(height: 32),
              // Tips
              const Text(
                'Conseils de sécurité',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4D5C),
                ),
              ),
              const SizedBox(height: 16),
              _buildTip('Restez en contact radio avec les autorités'),
              const SizedBox(height: 12),
              _buildTip('Communiquez votre position GPS'),
              const SizedBox(height: 12),
              _buildTip('Mettez les gilets de sauvetage à tout l\'équipage'),
              const SizedBox(height: 12),
              _buildTip('Éteignez les moteurs si nécessaire'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyNumber(String label, String number, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE74C3C), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1B4D5C),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  number,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE74C3C),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String tip) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFFFF9800), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF1B4D5C),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSOSConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Confirmer l\'alerte SOS'),
        content: const Text('Êtes-vous sûr de vouloir envoyer une alerte SOS ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE74C3C),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Alerte SOS envoyée aux autorités'),
                  backgroundColor: Color(0xFFE74C3C),
                  duration: Duration(seconds: 3),
                ),
              );
            },
            child: const Text('Envoyer SOS', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
