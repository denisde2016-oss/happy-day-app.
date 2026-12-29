import 'package:flutter/material.dart';

void main() => runApp(const HappyDayApp());

class HappyDayApp extends StatelessWidget {
  const HappyDayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HAPPY DAY Play & Learn',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFBF3),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF68B9D8)),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  final pages = const [
    HomePage(),
    SimplePage(title: 'Дети', subtitle: 'Карточки детей появятся здесь', icon: Icons.child_care_rounded),
    SimplePage(title: 'Дневник', subtitle: 'Ежедневные заметки и события', icon: Icons.menu_book_rounded),
    SimplePage(title: 'Чаты', subtitle: 'Сообщения с детским садом', icon: Icons.chat_bubble_rounded),
    SimplePage(title: 'Ещё', subtitle: 'Меню, календарь и настройки', icon: Icons.grid_view_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFE7F4FA),
        indicatorColor: const Color(0xFFFFE6A8),
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Главная'),
          NavigationDestination(icon: Icon(Icons.child_care_rounded), label: 'Дети'),
          NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Дневник'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_rounded), label: 'Чаты'),
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Ещё'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 8),
        Center(
          child: Column(children: [
            const Text('🌈 ☀️', style: TextStyle(fontSize: 34)),
            const Text('HAPPY DAY', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF3C8EAF), letterSpacing: 1.2)),
            Text('Play & Learn', style: TextStyle(fontSize: 16, color: Colors.orange.shade800, fontWeight: FontWeight.w700)),
          ]),
        ),
        const SizedBox(height: 24),
        const Text('Добро пожаловать!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF394B59))),
        const SizedBox(height: 6),
        const Text('Всё самое важное о дне ребёнка — в одном месте.', style: TextStyle(fontSize: 15, color: Color(0xFF667782))),
        const SizedBox(height: 20),
        const InfoCard(color: Color(0xFFE4F3FB), icon: Icons.child_friendly_rounded, title: 'Посещаемость', text: 'Статус ребёнка будет отображаться здесь.'),
        const InfoCard(color: Color(0xFFFFF0C9), icon: Icons.event_note_rounded, title: 'Сегодня в садике', text: 'Завтрак • Игры • Прогулка • Обед • Тихий час'),
        const InfoCard(color: Color(0xFFE5F3E5), icon: Icons.calendar_month_rounded, title: 'Ближайшие события', text: 'Здесь будут объявления и события сада.'),
        const InfoCard(color: Color(0xFFFCE8EE), icon: Icons.mail_rounded, title: 'Сообщения', text: 'Новые сообщения от детского сада появятся здесь.'),
        const SizedBox(height: 10),
        const Text('Демонстрационная версия', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12)),
      ],
    );
  }
}

class InfoCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String text;
  const InfoCard({super.key, required this.color, required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) => Card(
    color: color,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 30, color: const Color(0xFF527D91)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF394B59))),
          const SizedBox(height: 5),
          Text(text, style: const TextStyle(fontSize: 14, color: Color(0xFF586B75))),
        ])),
      ]),
    ),
  );
}

class SimplePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const SimplePage({super.key, required this.title, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 64, color: const Color(0xFF68AFCB)),
        const SizedBox(height: 16),
        Text(title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15, color: Colors.black54)),
        const SizedBox(height: 18),
        const Chip(label: Text('Демо-раздел')),
      ]),
    ),
  );
}
