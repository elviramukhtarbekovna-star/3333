import 'package:flutter/material.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // Белый фон для всех экранов
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Список наших экранов
  final List<Widget> _screens = [
    const SearchScreen(),    // 0 - Главный (Explore)
    const FavoritesScreen(), // 1 - Избранное
    const MenuScreen(),      // 2 - Меню
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      // Нижняя панель навигации точно по дизайну из Figma
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          // Тонкая аккуратная линия сверху панели
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 1.0),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white, // Чистый белый фон
          selectedItemColor: Colors.black, // Черный цвет для выбранной иконки
          unselectedItemColor: Colors.grey.shade400, // Светло-серый для остальных
          showSelectedLabels: false, // Отключаем текст (как на фото)
          showUnselectedLabels: false, // Отключаем текст
          type: BottomNavigationBarType.fixed, // Убираем лишние анимации смещения
          elevation: 0, // Убираем стандартную тень, так как есть линия

          items: const [
            BottomNavigationBarItem(
              // Иконка Explore (Компас)
              icon: Icon(Icons.explore_outlined, size: 28),
              activeIcon: Icon(Icons.explore, size: 28),
              label: '',
            ),
            BottomNavigationBarItem(
              // Иконка Избранного (Сердце)
              icon: Icon(Icons.favorite_border, size: 28),
              activeIcon: Icon(Icons.favorite, size: 28),
              label: '',
            ),
            BottomNavigationBarItem(
              // Иконка Меню (Полоски)
              icon: Icon(Icons.menu, size: 28),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}