import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  void _showResetDialog() {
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
                  'Відновлення доступу',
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
                  Icons.lock_reset,
                  size: 80,
                  color: iconColor,
                ),
                const SizedBox(height: 40),

                const Text(
                  'Введіть адресу електронної пошти, щоб отримати посилання для відновлення пароля:',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),

                // TextField (стилі з ThemeData)
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Ваш Email',
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 32),

                // ElevatedButton (стилі з ThemeData)
                ElevatedButton.icon(
                  onPressed: _showResetDialog,
                  icon: const Icon(Icons.send),
                  label: const Text('Надіслати'),
                ),
                const SizedBox(height: 24),

                // TextButton
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Скасувати / Назад до входу"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}