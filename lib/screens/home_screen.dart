import 'package:flutter/material.dart';
import 'meditation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _buttonScale = 1.0;
  
  // 1. Define a opacidade inicial como invisível (0.0)
  double _screenOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    // 2. Dispara o efeito de fade-in logo após a tela ser carregada
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _screenOpacity = 1.0; // Muda para totalmente visível
      });
    });
  }

  void _navegarParaSessao() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const MeditationScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB1E5C1), // Fundo Verde Pastel
      appBar: AppBar(
        title: const Text("Medita em Paz"),
        backgroundColor: const Color(0xFFB1E5C1), 
        elevation: 0,
      ),
      // 3. Envelopamos o Center com o AnimatedOpacity para suavizar a entrada de tudo
      body: AnimatedOpacity(
        opacity: _screenOpacity,
        duration: const Duration(milliseconds: 600), // Duração suave para o carregamento inicial
        curve: Curves.easeIn,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🌸 Flor de lótus
              const Icon(
                Icons.spa,
                size: 45,
                color: Color(0xFF2C5E3B),
              ),
              const SizedBox(height: 12),
              
              // 🧘 Pessoa meditando
              const Icon(
                Icons.self_improvement,
                size: 110,
                color: Color(0xFF2C5E3B),
              ),
              const SizedBox(height: 38),

              // Botão animado com efeito de escala
              AnimatedScale(
                scale: _buttonScale,
                duration: const Duration(milliseconds: 80),
                curve: Curves.easeOut,
                child: Listener(
                  onPointerDown: (_) => setState(() => _buttonScale = 1.05),
                  onPointerUp: (_) => setState(() => _buttonScale = 1.0),
                  onPointerCancel: (_) => setState(() => _buttonScale = 1.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C5E3B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 4,
                    ),
                    onPressed: _navegarParaSessao,
                    child: const Text(
                      "Escolher sessão",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
