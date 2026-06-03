import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_colors.dart';
import 'package:coldorbit_medtrack/ui/components/intro_page.dart';

class IntroScreen extends StatefulWidget {
  final VoidCallback onIntroFinished;

  const IntroScreen({super.key, required this.onIntroFinished});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<IntroPage> _pages = [
    IntroPage(
      icon: Icons.satellite_alt,
      titulo: 'Rastreio com dados satelitais',
      descricao:
          'O ColdOrbit MedTrack simula o uso de geolocalização e dados '
          'satelitais para acompanhar medicamentos, vacinas e insumos '
          'termossensíveis durante o transporte.',
    ),
    IntroPage(
      icon: Icons.local_shipping,
      titulo: 'Rotas críticas monitoradas',
      descricao:
          'Veja origem, destino, status da rota e temperatura registrada, '
          'especialmente em regiões remotas ou com menor infraestrutura de '
          'comunicação.',
    ),
    IntroPage(
      icon: Icons.public,
      titulo: 'Controle remoto da carga',
      descricao:
          'Transforme informações espaciais e leituras de sensores em alertas '
          'para apoiar decisões no envio e recebimento de cargas médicas '
          'sensíveis.',
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _avancar() {
    if (_isLastPage) {
      widget.onIntroFinished();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _voltar() {
    if (_currentPage == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.12,
                          ),
                          child: Icon(
                            page.icon,
                            size: 72,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          page.titulo,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.descricao,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final active = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Row(
                children: [
                  TextButton(
                    onPressed: _currentPage == 0 ? null : _voltar,
                    child: const Text('Voltar'),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _avancar,
                    child: Text(_isLastPage ? 'Começar' : 'Avançar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
