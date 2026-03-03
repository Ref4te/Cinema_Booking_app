import 'package:flutter/material.dart';

class TextFieldExampleApp extends StatelessWidget {
  const TextFieldExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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

  void _printValues() {
    print("Login: ${_loginController.text}");
    print("Password: ${_passwordController.text}");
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
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // 🔹 LOGIN
          TextField(
            controller: _loginController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Login',
            ),
          ),

          const SizedBox(height: 15),

          // 🔹 PASSWORD
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _printValues,
            child: const Text("Получить данные"),
          )
        ],
      ),
    );
  }
}