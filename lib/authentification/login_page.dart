import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// Убедитесь, что файл называется именно так
import 'registration_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Login & Password')),
        body: const Center(child: ObscuredTextFieldSample()),
      ),
    );
  }
}

class ObscuredTextFieldSample extends StatefulWidget {
  const ObscuredTextFieldSample({super.key});

  @override
  State<ObscuredTextFieldSample> createState() =>
      _ObscuredTextFieldSampleState();
}

class _ObscuredTextFieldSampleState extends State<ObscuredTextFieldSample> {
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // ФУНКЦИЯ ПЕРЕХОДА
  void _navigateToRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(
        // RegistrationPage — это класс из файла registration_page.dart
        builder: (context) => const RegistrationPage(),
      ),
    );
  }

  void _handleLogin() {
    // Ваша логика валидации...
    print("Вход успешен ✅");
  }

  Widget _buildButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _loginController,
            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Login / Email'),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Пароль'),
          ),
          const SizedBox(height: 25),
          _buildButton(
            text: "Вход",
            color: const Color(0xFFE50B14),
            onPressed: _handleLogin,
          ),
          const SizedBox(height: 12),
          // ВТОРАЯ КНОПКА С ФУНКЦИЕЙ ПЕРЕХОДА
          _buildButton(
            text: "Зарегистрироваться",
            color: Colors.black87,
            onPressed: _navigateToRegistration, // Вызов функции перехода
          ),
        ],
      ),
    );
  }
}