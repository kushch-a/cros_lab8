import 'package:flutter/material.dart';

import '../services/api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final ApiService _apiService = ApiService();

  void _showSignupDialog() async {
    if (_formKey.currentState!.validate()) {

      final data = {
        'action': 'register',
        'name': _nameController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
      };

      // Надсилання запиту через dio
      final response = await _apiService.sendPost('signup', data); // POST на /signup

      // Відображення результату
      showDialog(
        context: context,
        builder: (BuildContext ctx) {
          return AlertDialog(
            title: const Text('API Response'),
            content: Text(
              'Status: ${response.statusCode}\n'
                  'Data sent to RequestCatcher.',
            ),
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
  }

  @override
  Widget build(BuildContext context) {
    final Color iconColor = Theme.of(context).primaryColor;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Виправлено: додано обов'язковий padding
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text( // Виправлено: видалено const
                    'Створіть свій обліковий запис',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: iconColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  Icon( // Виправлено: видалено const
                    Icons.person_add_alt_1,
                    size: 80,
                    color: iconColor,
                  ),
                  const SizedBox(height: 40),

                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Ім\'я користувача',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Ім\'я є обов\'язковим';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Логін (Email)',
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email обов\'язковий';
                      }
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return 'Введіть коректний формат Email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Пароль',
                      prefixIcon: Icon(Icons.lock),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Пароль обов\'язковий';
                      }
                      if (value.length < 7) {
                        return 'Пароль має містити не менше 7 символів';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Підтвердження пароля',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Повторіть пароль';
                      }
                      if (value != _passwordController.text) {
                        return 'Паролі не співпадають';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  ElevatedButton.icon(
                    onPressed: _showSignupDialog,
                    icon: const Icon(Icons.app_registration),
                    label: const Text('Зареєструватися'),
                  ),
                  const SizedBox(height: 24),

                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Вже маю аккаунт (Назад)"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}