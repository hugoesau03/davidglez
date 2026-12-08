import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Pestañas hermanas (Inicio, Eventos, Agenda…): "fade through" de Material.
/// La anterior se desvanece rápido y la nueva aparece con fundido y un leve
/// crecimiento (96 % → 100 %).
Page<void> paginaSeccion(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 260),
      reverseTransitionDuration: const Duration(milliseconds: 200),
      transitionsBuilder: (context, animacion, secundaria, hijo) {
        if (MediaQuery.disableAnimationsOf(context)) return hijo;
        final entra = CurvedAnimation(
          parent: animacion,
          curve: const Interval(0.3, 1, curve: Curves.easeOutCubic),
        );
        final sale = CurvedAnimation(
          parent: secundaria,
          curve: const Interval(0, 0.3, curve: Curves.easeIn),
        );
        return FadeTransition(
          opacity: ReverseAnimation(sale),
          child: FadeTransition(
            opacity: entra,
            child: ScaleTransition(
              scale: Tween(begin: 0.96, end: 1.0).animate(entra),
              child: hijo,
            ),
          ),
        );
      },
    );

/// Un detalle dentro de una sección (un evento, un cliente…): entra
/// deslizándose un poco desde la derecha con fundido, y sale igual.
Page<void> paginaDetalle(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      transitionsBuilder: (context, animacion, secundaria, hijo) {
        if (MediaQuery.disableAnimationsOf(context)) return hijo;
        final curva = CurvedAnimation(
          parent: animacion,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curva,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0.06, 0),
              end: Offset.zero,
            ).animate(curva),
            child: hijo,
          ),
        );
      },
    );
