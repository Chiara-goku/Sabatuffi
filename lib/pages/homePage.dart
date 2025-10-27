import 'package:divery_flutter/theme/appColors.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: AppColors.navy,
      ),
      body: Center(
        child: Text(
          'Benvenuto!',
          style: TextStyle(
            fontSize: 24,
            color: AppColors.navy,
          ),
        ),
      ),
    );
  }
}
