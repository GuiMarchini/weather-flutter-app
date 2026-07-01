import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  final int colunas;
  final int quantidadeCidades;

  const AreaCidades({
    super.key,
    required this.colunas,
    required this.quantidadeCidades,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.85,
      ),
      itemCount: quantidadeCidades,
      itemBuilder: (context, index) => CidadeCard(cidade: listaCidades[index]),
    );
  }
}