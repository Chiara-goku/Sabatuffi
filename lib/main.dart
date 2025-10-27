import 'package:divery_flutter/pages/loginPage.dart';
import 'package:divery_flutter/theme/appColors.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Corso Tuffi',
      debugShowCheckedModeBanner: false, // 👈 per rimuovere il banner rosso
      theme: ThemeData(
        useMaterial3: true, // 👈 migliora lo stile generale (puoi toglierlo se non vuoi Material 3)
        fontFamily: 'RobotoCondensed', // 👈 font globale

        // 🎨 Colori principali
        primaryColor: AppColors.navy,
        scaffoldBackgroundColor: AppColors.white,

        // 🧭 AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navy,
          foregroundColor: AppColors.white,
          titleTextStyle: TextStyle(
            fontFamily: 'RobotoCondensed',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColors.white,
          ),
          centerTitle: true,
        ),

        // 🪄 Pulsanti
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.lightBlue,
            foregroundColor: AppColors.white,
            textStyle: const TextStyle(
              fontFamily: 'RobotoCondensed',
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.navy,
            textStyle: const TextStyle(
              fontFamily: 'RobotoCondensed',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // ✍️ Input (campi di testo)
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightBlue, width: 2),
          ),
          labelStyle: TextStyle(
            color: AppColors.navy,
            fontFamily: 'RobotoCondensed',
          ),
        ),

        // 📝 Testi generali
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
          labelSmall: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ),

      // 📱 Pagina iniziale
      home: LoginPage(),
    );
  }
}
