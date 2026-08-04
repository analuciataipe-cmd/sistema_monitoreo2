import 'package:flutter/widgets.dart';

/// Anchos de referencia para decidir layout por plataforma:
/// - Personal Asistencial se optimiza para el rango "mobile" (Android).
/// - Ingeniería Clínica se optimiza para el rango "desktop" (Windows/Web).
class AppBreakpoints {
  const AppBreakpoints._();

  static const double mobile = 600;
  static const double desktop = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobile;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;
}

/// Elige entre [mobile], [tablet] y [desktop] según el ancho disponible.
/// [tablet] es opcional: si no se define, se usa [desktop] entre los dos
/// breakpoints.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width >= AppBreakpoints.desktop) {
      return desktop;
    }
    if (width >= AppBreakpoints.mobile) {
      return tablet ?? desktop;
    }
    return mobile;
  }
}
