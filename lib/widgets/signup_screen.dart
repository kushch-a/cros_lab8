import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  void _showSignupDialog() {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: Text('Message'), // Уніфікований заголовок
          content: Text("Need to implement"), // Уніфікований текст
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('ОК'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color iconColor = Theme.of(context).primaryColor;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // ВИПРАВЛЕНО: Прибрано 'const'
                Text(
                  'Створіть свій обліковий запис',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: iconColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // ВИПРАВЛЕНО: Прибрано 'const'
                Icon(
                  Icons.person_add_alt_1,
                  size: 80,
                  color: iconColor,
                ),
                const SizedBox(height: 40),

                // TextField (стилі з ThemeData)
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Електронна пошта',
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 16),

                // TextField (стилі з ThemeData)
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Пароль',
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 16),

                // TextField (стилі з ThemeData)
                TextField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Підтвердження пароля',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                const SizedBox(height: 32),

                // ElevatedButton (стилі з ThemeData)
                ElevatedButton.icon(
                  onPressed: _showSignupDialog,
                  icon: const Icon(Icons.app_registration),
                  label: const Text('Зареєструватися'),
                ),
                const SizedBox(height: 24),

                // OutlinedButton (стилі з ThemeData)
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Вже маю аккаунт (Назад)"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}