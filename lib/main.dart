import 'package:flutter/material.dart';
import '../homepage/home_page.dart';
import '../authentification/login_page.dart';

import 'package:flutter/material.dart';
import 'authentification/login_page.dart'; // Укажите правильный путь к вашему файлу

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cinema Booking',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      // Здесь мы указываем первую страницу, которая откроется
      home: const LoginPage(),
    );
  }
}





//
// void main() => runApp(const BottomNavigationBarExampleApp());
//
// class BottomNavigationBarExampleApp extends StatelessWidget {
//   const BottomNavigationBarExampleApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(
//         brightness: Brightness.dark,
//         scaffoldBackgroundColor: const Color(0xFF121212),
//         bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//           backgroundColor: Color(0xFF1E1E1E),
//           selectedItemColor: Colors.amber,
//           unselectedItemColor: Colors.grey,
//           type: BottomNavigationBarType.fixed, // ✅ для 4 вкладок
//         ),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF1E1E1E),
//         ),
//       ),
//       home: const BottomNavigationBarExample(),
//     );
//   } // ✅ закрыли build
// } // ✅ закрыли класс
//
// class BottomNavigationBarExample extends StatefulWidget {
//   const BottomNavigationBarExample({super.key});
//
//   @override
//   State<BottomNavigationBarExample> createState() =>
//       _BottomNavigationBarExampleState();
// }
//
// class _BottomNavigationBarExampleState extends State<BottomNavigationBarExample> {
//   int _selectedIndex = 0;
//
//   static const TextStyle optionStyle = TextStyle(
//     fontSize: 30,
//     fontWeight: FontWeight.bold,
//   );
//
//   late final List<Widget> _widgetOptions = <Widget>[
//     const HomePage(), // если у HomePage есть const-конструктор
//     const Text('Index 1: Фильмы', style: optionStyle),
//     const Text('Index 2: Кинотеатры', style: optionStyle),
//     const Text('Index 3: Мои билеты', style: optionStyle),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(child: _widgetOptions[_selectedIndex]),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed, // ✅
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Главная',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.local_movies),
//             label: 'Фильмы',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.place_outlined),
//             label: 'Кинотеатры',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_bag_outlined),
//             label: 'Мои билеты',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }