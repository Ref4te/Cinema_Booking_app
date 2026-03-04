import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_page.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Регистрация')),
        body: const Center(
          // Используем SingleChildScrollView, чтобы поля не перекрывались клавиатурой
          child: SingleChildScrollView(
            child: RegistrationForm(),
          ),
        ),
      ),
    );
  }
}

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  // Контроллеры для всех полей
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Логика регистрации
  void _handleRegister() {
    String firstName = _firstNameController.text.trim();
    String lastName = _lastNameController.text.trim();
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String confirmPassword = _confirmPasswordController.text.trim();

    // Простая проверка на пустые поля
    if (firstName.isEmpty || lastName.isEmpty || email.isEmpty || password.isEmpty) {
      print("Ошибка: Все поля должны быть заполнены");
      return;
    }

    // Валидация Email (gmail.com или mail.ru, как в вашем примере)
    final emailRegex = RegExp(r'^[\w-\.]+@(gmail\.com|mail\.ru)$');
    if (!emailRegex.hasMatch(email)) {
      print("Ошибка: Некорректный email (разрешены gmail.com или mail.ru)");
      return;
    }

    // Проверка длины пароля
    if (password.length < 6) {
      print("Ошибка: Пароль слишком короткий (мин. 6 символов)");
      return;
    }

    // Сравнение паролей
    if (password != confirmPassword) {
      print("Ошибка: Пароли не совпадают");
      return;
    }

    print("Регистрация успешна! ✅");
    print("Пользователь: $firstName $lastName ($email)");
  }

  // Общий метод для создания полей ввода
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool isPassword = false,
    List<TextInputFormatter>? formatters,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        inputFormatters: formatters,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
      ),
    );
  }
  //Функция перехода
  void _navigateToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        // RegistrationPage — это класс из файла registration_page.dart
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTextField(controller: _firstNameController, label: 'Имя'),
          _buildTextField(controller: _lastNameController, label: 'Фамилия'),
          _buildTextField(
            controller: _emailController,
            label: 'Email',
            formatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          ),
          _buildTextField(
            controller: _passwordController,
            label: 'Пароль',
            isPassword: true,
            formatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          ),
          _buildTextField(
            controller: _confirmPasswordController,
            label: 'Подтвердите пароль',
            isPassword: true,
            formatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          ),

          const SizedBox(height: 10),

          // Кнопка регистрации
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE50B14),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: _handleRegister,
              child: const Text("Зарегистрироваться",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
              ),
            ),
          ),

          TextButton(
            onPressed: _navigateToLogin,
            child: const Text("Уже есть аккаунт? Войти",
                style: TextStyle(color: Colors.black54)
            ),
          ),
          const SizedBox(height: 10),

        ],
      ),
    );
  }
}