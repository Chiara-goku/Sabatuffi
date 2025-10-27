import 'package:divery_flutter/pages/homePage.dart';
import 'package:divery_flutter/theme/appColors.dart';
import 'package:divery_flutter/theme/appFont.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'registerPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _auth = FirebaseAuth.instance;
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    try {
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Errore durante il login')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SabaTUFFI'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),
                // Titolo grande
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'PRESENZE DEL SABATO',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.navy,
                          fontWeight: AppFont.title1().fontWeight,
                          fontStyle: AppFont.title1().fontStyle,
                        ),
                    softWrap: false,
                    
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Accedi per continuare',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.navy.withOpacity(0.8),
                      ),
                ),
                const SizedBox(height: 32),

                // Campo Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 16),

                // Campo Password
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                const SizedBox(height: 32),

                // Bottone Login
                _isLoading
                    ? const CircularProgressIndicator(color: AppColors.navy)
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _login,
                          child: const Text('LOGIN'),
                        ),
                      ),
                const SizedBox(height: 16),

                // Link Registrazione
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RegisterPage()),
                    );
                  },
                  child: const Text("Non hai un account? Registrati"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
