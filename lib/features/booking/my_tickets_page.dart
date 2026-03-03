import 'package:flutter/material.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Заглушка: позже заменим на реальные данные из Firestore/БД
    return Scaffold(
      appBar: AppBar(title: const Text('Мои билеты')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const ListTile(
              leading: Icon(Icons.movie_outlined),
              title: Text('Пока тут будет список твоих броней'),
              subtitle: Text('Подключим базу данных позже'),
            ),
          ),
        ],
      ),
    );
  }
}