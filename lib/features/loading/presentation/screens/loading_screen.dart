import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rutas_flutter/features/home/presentation/screens/home_page_screen.dart';
import 'package:rutas_flutter/features/loading/presentation/screens/welcome_screen.dart';
import 'package:rutas_flutter/features/loading/presentation/state/button_loading_state_provider.dart';
import 'package:rutas_flutter/features/loading/presentation/widgets/loading_progress_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoadingScreen extends ConsumerWidget {
  final String subtitle;
  final Duration loadingDuration;

  const LoadingScreen({
    super.key,
    this.subtitle =
        'Tu compañero de ruta en el desarrollo móvil, sin importar tu nivel',
    this.loadingDuration = const Duration(seconds: 3),
  });

  // Paleta basada en el logo de RutaFlutter
  static const Color _background = Color(0xFF050D24);
  static const Color _logoTeal = Color(0xFF68A4B8);
  static const Color _flutterSky = Color(0xFF54C5F8);
  static const Color _disabledButton = Color(0xFF14233F);
  static const Color _disabledText = Color(0xFF94A3B8);
  static const List<Color> _loadingGradient = [
    Color(0xFF040B22), // Azul marino profundo
    Color(0xFF0A1A4D), // Azul marino del logo
    Color(0xFF0B2A3A), // Teal profundo
  ];

  Widget _buildLogo(double imageHeight) {
    return Container(
      height: imageHeight * 0.95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/logo.jpg',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(Icons.route_rounded, size: 40, color: _logoTeal),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    final bool isLandscape = width > height;
    final double imageHeight = isLandscape ? height * 0.20 : height * 0.15;

    final btnEnabled = ref.watch(buttonState);

    return Scaffold(
      backgroundColor: _background,
      body: Stack(
        children: [
          // 1. Fondo degradado
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: _loadingGradient,
                ),
              ),
            ),
          ),

          // 2. Contenido principal centrado
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: height * 0.08),

                      // Logo con marco estilizado
                      _buildLogo(imageHeight),

                      const SizedBox(height: 16),

                      // Título: Ruta en primera línea y Flutter debajo en menor tamaño
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Ruta',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.5,
                              height: 1.1,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Flutter',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0xD9FFFFFF),
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.05),

                      // Barra de progreso animada
                      Container(
                        padding: const EdgeInsets.all(8),
                        child: LoadingProgressBar(
                          width: width * 0.70,
                          lineHeight: 18,
                          animationDurationMs: loadingDuration.inMilliseconds,
                          onAnimationEnd: () =>
                              ref.read(buttonState.notifier).enableButton(),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Subtítulo descriptivo
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: _flutterSky,
                            letterSpacing: -0.2,
                            height: 1.4,
                          ),
                        ),
                      ),

                      SizedBox(height: 12 + height * 0.04),

                      // Botón Continuar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 30),
                        child: TextButton(
                          onPressed: btnEnabled
                              ? () => getFirstWelcome(context)
                              : null,
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(
                              btnEnabled ? _logoTeal : _disabledButton,
                            ),
                            padding: WidgetStateProperty.all<EdgeInsets>(
                              const EdgeInsets.symmetric(
                                horizontal: 42,
                                vertical: 12,
                              ),
                            ),
                            shape:
                                WidgetStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          child: Text(
                            'Continuar',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: btnEnabled ? Colors.white : _disabledText,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getFirstWelcome(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool firstWelcome = prefs.getBool('firstWelcome') ?? true;

    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            firstWelcome ? const WelcomeScreen() : const HomePageScreen(),
      ),
    );
  }
}
