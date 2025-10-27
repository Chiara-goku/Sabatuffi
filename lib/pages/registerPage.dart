import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:divery_flutter/theme/appColors.dart';
import 'package:divery_flutter/theme/appFont.dart'; // 👈 importa qui
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  bool _isLoading = false;
  String? _selectedRole;

  void _register() async {
    if (_selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seleziona un ruolo')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'name': _nameController.text.trim(),
        'surname': _surnameController.text.trim(),
        'role': _selectedRole,
        'email': _emailController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registrazione completata!')),
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Errore durante la registrazione')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text('Registrazione', style: AppFont.title1(color: AppColors.white)),
        backgroundColor: AppColors.navy,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                style: AppFont.body1(),
                decoration: InputDecoration(
                  labelText: 'Nome',
                  labelStyle: AppFont.subtitle1(color: AppColors.navy),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.lightBlue),
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _surnameController,
                style: AppFont.body1(),
                decoration: InputDecoration(
                  labelText: 'Cognome',
                  labelStyle: AppFont.subtitle1(color: AppColors.navy),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.lightBlue),
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // 🔽 Dropdown per il ruolo
              DropdownButtonFormField<String>(
                value: _selectedRole,
                style: AppFont.body1(),
                decoration: InputDecoration(
                  labelText: 'Ruolo',
                  labelStyle: AppFont.subtitle1(color: AppColors.navy),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.lightBlue),
                  ),
                  border: const OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Allenatore',
                    child: Text('Allenatore'),
                  ),
                  DropdownMenuItem(
                    value: 'Atleta',
                    child: Text('Atleta'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedRole = value;
                  });
                },
              ),

              const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                style: AppFont.body1(),
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: AppFont.subtitle1(color: AppColors.navy),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.lightBlue),
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                style: AppFont.body1(),
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: AppFont.subtitle1(color: AppColors.navy),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.lightBlue),
                  ),
                  border: const OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 24),

              _isLoading
                  ? CircularProgressIndicator(color: AppColors.navy)
                  : ElevatedButton(
                      onPressed: _register,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lightBlue,
                        foregroundColor: AppColors.white,
                        textStyle: AppFont.subtitle1(color: AppColors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                      ),
                      child: const Text('Registrati'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
