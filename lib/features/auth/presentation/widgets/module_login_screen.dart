import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/user_module.dart';
import '../../../../core/widgets/branded_header.dart';
import '../../domain/auth_exceptions.dart';
import '../providers/session_provider.dart';
import 'biometric_quick_access_notice.dart';

/// Implementación real y única del formulario de login. Las pantallas
/// públicas (ClinicalEngineeringLoginScreen / AssistanceLoginScreen) son
/// wrappers delgados que solo fijan [module]/[title]/[subtitle] — así no se
/// duplica la lógica de autenticación entre los dos módulos.
class ModuleLoginScreen extends StatefulWidget {
  const ModuleLoginScreen({
    super.key,
    required this.module,
    required this.title,
    required this.subtitle,
  });

  final UserModule module;
  final String title;
  final String subtitle;

  @override
  State<ModuleLoginScreen> createState() => _ModuleLoginScreenState();
}

class _ModuleLoginScreenState extends State<ModuleLoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _hidePassword = true;
  bool _rememberSession = true;

  Future<void> _signIn() async {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage('Completa el usuario y la contraseña.');
      return;
    }

    final sessionProvider = context.read<SessionProvider>();

    setState(() {
      _isLoading = true;
    });

    try {
      // go_router escucha a SessionProvider (refreshListenable) y navega a
      // la home del módulo automáticamente cuando el login se completa.
      await sessionProvider.signIn(
        email: email,
        password: password,
        expectedModule: widget.module,
      );
    } on AuthValidationException catch (error) {
      if (!mounted) return;
      _showMessage(error.message);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(_firebaseErrorMessage(error.code));
    } catch (_) {
      if (!mounted) return;
      _showMessage('Ocurrió un error inesperado.');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _firebaseErrorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'El correo electrónico no es válido.';
      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada.';
      case 'user-not-found':
        return 'No existe un usuario con ese correo.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'El correo o la contraseña son incorrectos.';
      case 'too-many-requests':
        return 'Demasiados intentos. Intenta nuevamente más tarde.';
      case 'network-request-failed':
        return 'No se pudo conectar. Revisa tu conexión a internet.';
      default:
        return 'No se pudo iniciar sesión.';
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 280,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0D47A1),
                  Color(0xFF1976D2),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                if (context.canPop())
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      tooltip: 'Volver a selección de acceso',
                      onPressed: () => context.pop(),
                    ),
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 8,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Column(
                          children: [
                            const SizedBox(height: 8),
                            BrandedHeader(
                              title: widget.title,
                              subtitle: widget.subtitle,
                            ),
                            const SizedBox(height: 34),
                            _LoginFormCard(
                              emailController: _emailController,
                              passwordController: _passwordController,
                              hidePassword: _hidePassword,
                              rememberSession: _rememberSession,
                              isLoading: _isLoading,
                              onTogglePasswordVisibility: () {
                                setState(() => _hidePassword = !_hidePassword);
                              },
                              onToggleRememberSession: (value) {
                                setState(
                                  () => _rememberSession = value ?? false,
                                );
                              },
                              onSubmit: _signIn,
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginFormCard extends StatelessWidget {
  const _LoginFormCard({
    required this.emailController,
    required this.passwordController,
    required this.hidePassword,
    required this.rememberSession,
    required this.isLoading,
    required this.onTogglePasswordVisibility,
    required this.onToggleRememberSession,
    required this.onSubmit,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool hidePassword;
  final bool rememberSession;
  final bool isLoading;
  final VoidCallback onTogglePasswordVisibility;
  final ValueChanged<bool?> onToggleRememberSession;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Iniciar sesión',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Ingresa con tu cuenta institucional.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: hidePassword,
              onSubmitted: (_) => onSubmit(),
              decoration: InputDecoration(
                labelText: 'Contraseña',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: onTogglePasswordVisibility,
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              value: rememberSession,
              onChanged: onToggleRememberSession,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Mantener la sesión iniciada',
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : onSubmit,
                child: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Iniciar sesión'),
              ),
            ),
            const SizedBox(height: 18),
            const BiometricQuickAccessNotice(),
          ],
        ),
      ),
    );
  }
}
