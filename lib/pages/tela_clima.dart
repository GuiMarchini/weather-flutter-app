import 'package:flutter/material.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;
    String dispositivo = largura < 600 ? 'Celular' : largura < 900 ? 'Tablet' : 'Desktop';
    int colunas = largura < 600 ? 1 : largura < 900 ? 2 : 3;
    int totalCidades = largura < 600 ? 4 : 6;
    bool isTablet = largura >= 600 && largura < 900;
    bool isDesktop = largura >= 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: 40, bottom: 16),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: isDesktop ? 16 / 3 : 16 / 6,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color.fromARGB(255, 164, 80, 80), Color.fromARGB(255, 205, 187, 129)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'Clima Agora',
                              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            Text(
                              'Confira as condições do tempo em tempo real.',
                              style: TextStyle(fontSize: 20, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Largura: ${largura.toInt()}px | $dispositivo',
                            style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                          ),
                          if (isDesktop)
                            const Text(
                              'Dados atualizados em tempo real',
                              style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                            ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _buildFilter('Ensolarado', true),
                          _buildFilter('Chuvoso', false),
                          _buildFilter('Frio', false),
                          _buildFilter('Quente', false),
                          _buildFilter('Nublado', false),
                          _buildFilter('Vento Forte', false),
                        ],
                      ),
                      const SizedBox(height: 32),
                      if (isTablet) ...[
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.calendar_month_rounded),
                            label: const Text('Ver previsão para 7 dias'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 202, 165, 134),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      if (isDesktop)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: AreaCidades(colunas: colunas, quantidadeCidades: totalCidades),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 1,
                              child: PainelInformacoes(exibirMensagemExtra: isDesktop),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            AreaCidades(colunas: colunas, quantidadeCidades: totalCidades),
                            const SizedBox(height: 24),
                            PainelInformacoes(exibirMensagemExtra: isDesktop),
                            const SizedBox(height: 32),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilter(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: active ? const Color.fromARGB(255, 172, 99, 99) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: active ? const Color.fromARGB(255, 197, 182, 132) : Colors.grey.shade300),
        boxShadow: [
          if (active)
            BoxShadow(
              color: const Color.fromARGB(255, 164, 80, 80).withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
        ],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}