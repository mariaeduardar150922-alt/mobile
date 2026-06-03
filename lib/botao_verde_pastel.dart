import 'package:flutter/material.dart';

class BotaoVerdePastel extends StatefulWidget {
  final String texto;
  final VoidCallback onTap;

  const BotaoVerdePastel({
    super.key,
    required this.texto,
    required this.onTap,
  });

  @override
  State<BotaoVerdePastel> createState() => _BotaoVerdePastelState();
}

class _BotaoVerdePastelState extends State<BotaoVerdePastel> {
  double _escala = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _escala = 1.05),
      onTapUp: (_) {
        setState(() => _escala = 1.0);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _escala = 1.0),
      child: AnimatedScale(
        scale: _escala,
        duration: const Duration(milliseconds: 80),
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFB1E5C1),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFB1E5C1).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            widget.texto,
            style: const TextStyle(
              color: Color(0xFF2C5E3B),
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
