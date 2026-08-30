import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'main_navigation_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 400,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.home_outlined,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Alquiler Directo',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Encuentra tu próximo hogar sin intermediarios',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainNavigationPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.email_outlined),
                        label: const Text('Continuar con Email'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.g_mobiledata),
                        label: const Text('Continuar con Google'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                             builder: (_) => const MainNavigationPage(),
                           ),
                          );
                        },
                        icon: const Icon(Icons.phone_outlined),
                        label: const Text('Continuar con Teléfono'),
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Al continuar, aceptas nuestros Términos de Servicio y Política de Privacidad',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        '¿Ya tienes cuenta? Iniciar sesión',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}