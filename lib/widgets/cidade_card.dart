import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  final CidadeClima cidade;

  const CidadeCard({super.key, required this.cidade});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 204, 204, 204),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 237, 237),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(cidade.icone, size: 32, color: const Color.fromARGB(255, 164, 80, 80)),
          ),
          const SizedBox(height: 16),
          Text(cidade.nome, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Text(cidade.temperatura, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          Text(cidade.condicao, style: TextStyle(color: Colors.grey.shade600)),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 237, 237),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Ver detalhes',
                style: TextStyle(color: Color.fromARGB(255, 164, 80, 80), fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}