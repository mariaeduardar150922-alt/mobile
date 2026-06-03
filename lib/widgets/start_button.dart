import 'package:flutter/material.dart';

class StartButton extends StatefulWidget {
  const StartButton({super.key});

  @override
  State<StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<StartButton> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Mantivemos o GestureDetector que você já usa, apenas ajustando as configurações internas
      onTapDown: (_) => setState(() => scale = 1.05), // Aumento sutil e elegante (5%)
      onTapUp: (_) => setState(() => scale = 1.0),
      onTapCancel: () => setState(() => scale = 1.0), // Garante o retorno se arrastar o dedo fora
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 80), // Reduzido de 150ms para 80ms (Muito mais rápido!)
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18), // Ajuste de tamanho interno
          decoration: BoxDecoration(
            color: const Color(0xFF2C5E3B), // O verde escuro idêntico ao do primeiro botão
            borderRadius: BorderRadius.circular(24), // Bordas bem arredondadas combinando com a UI
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2C5E3B).withAlpha(50),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            "Iniciar Meditação",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
