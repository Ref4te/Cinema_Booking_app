import 'package:flutter/material.dart';

class TextFieldExampleApp extends StatelessWidget {
  const TextFieldExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Obscured Textfield')),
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

  final TextEditingController _controller = TextEditingController();

  void _printValue() {
    print(_controller.text); // 🔥 вот тут получаем текст
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controller,
            obscureText: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _printValue,
            child: const Text("Получить значение"),
          )
        ],
      ),
    );
  }
}