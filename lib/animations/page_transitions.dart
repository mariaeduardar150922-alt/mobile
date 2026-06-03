import 'package:flutter/material.dart';

class PageTransitions {
  static Route fadeRoute(Widget page) {
    return PageRouteBuilder(
      // 1. Reduzido para 300ms para garantir que a navegação seja rápida e fluida
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 250), // Tempo ao voltar de tela
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        // 2. Criando uma animação com curva suave (suaviza o início e fim do fade)
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );

        return FadeTransition(
          opacity: curvedAnimation, 
          child: child,
        );
      },
    );
  }
}
