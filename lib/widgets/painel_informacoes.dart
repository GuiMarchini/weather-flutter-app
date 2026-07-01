import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  final bool exibirMensagemExtra;

  const PainelInformacoes({super.key, this.exibirMensagemExtra = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF212529),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informações Extras',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildRow(Icons.water_drop_outlined, 'Umidade', '65%'),
          _buildRow(Icons.air_rounded, 'Vento', '12 km/h'),
          _buildRow(Icons.thermostat_rounded, 'Sensação', '30°C'),
          _buildRow(Icons.wb_sunny_outlined, 'Nascer do sol', '06:10'),
        ],
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: Colors.white54, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.white70)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}