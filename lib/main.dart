import 'package:flutter/material.dart';
import 'widgets/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Визначення сірих кольорів для уніфікації теми
    const MaterialColor primaryGrey = Colors.grey;
    final Color darkGrey = Colors.grey.shade700;
    final Color mediumGrey = Colors.grey.shade500;
    final Color lightGrey = Colors.grey.shade300;

    return MaterialApp(
      title: 'Auth Theme Grey Demo',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: primaryGrey,
        primaryColor: darkGrey,

        // Стилізація Elevated Buttons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            backgroundColor: darkGrey,
            foregroundColor: Colors.white,
          ),
        ),

        // Стилізація Outlined Buttons
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            padding: const EdgeInsets.symmetric(vertical: 12),
            side: BorderSide(color: mediumGrey, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(fontSize: 16),
            foregroundColor: darkGrey,
          ),
        ),

        // Стилізація TextField
        inputDecorationTheme: InputDecorationTheme(
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            borderSide: BorderSide(color: lightGrey, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            borderSide: BorderSide(color: darkGrey, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
      home: const SignInScreen(),
    );
  }
}