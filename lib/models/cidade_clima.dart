import 'package:flutter/material.dart';

class CidadeClima {
  final String nome;
  final String temperatura;
  final String condicao;
  final IconData icone;

  CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
  });
}

final List<CidadeClima> listaCidades = [
  CidadeClima(nome: 'Belo Horizonte', temperatura: '28°C', condicao: 'Ensolarado', icone: Icons.wb_sunny_rounded),
  CidadeClima(nome: 'Curitiba', temperatura: '17°C', condicao: 'Chuvoso', icone: Icons.umbrella_rounded),
  CidadeClima(nome: 'São Paulo', temperatura: '22°C', condicao: 'Nublado', icone: Icons.cloud_rounded),
  CidadeClima(nome: 'Rio de Janeiro', temperatura: '32°C', condicao: 'Quente', icone: Icons.wb_sunny_rounded),
  CidadeClima(nome: 'Porto Alegre', temperatura: '15°C', condicao: 'Frio', icone: Icons.ac_unit_rounded),
  CidadeClima(nome: 'Natal', temperatura: '29°C', condicao: 'Vento Forte', icone: Icons.air_rounded),
];