
import 'package:flutter/material.dart';

void main() => runApp(const HappyDayApp());

class AppColors {
  static const cream = Color(0xFFFFFBF3);
  static const blue = Color(0xFFE4F3FB);
  static const yellow = Color(0xFFFFF1CB);
  static const green = Color(0xFFE7F3E5);
  static const pink = Color(0xFFFCE8EE);
  static const lavender = Color(0xFFEFE9FA);
  static const text = Color(0xFF394B59);
  static const muted = Color(0xFF71808A);
  static const accent = Color(0xFF438EAE);
  static const nav = Color(0xFFD9EDF6);
}

class HappyDayApp extends StatelessWidget {
  const HappyDayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HAPPY DAY Play & Learn',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          surface: AppColors.cream,
        ),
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
  bool galleryOpen = false;

  final titles = const [
    'Главная',
    'Дети',
    'Дневник',
    'Чаты',
    'Ещё',
  ];

  final icons = const [
    Icons.home_rounded,
    Icons.child_care_rounded,
    Icons.menu_book_rounded,
    Icons.chat_bubble_rounded,
    Icons.grid_view_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onOpenGallery: () {
        setState(() => galleryOpen = true);
      }),
      const SimplePage(
        title: 'Дети',
        subtitle: 'Карточки детей появятся здесь',
        icon: Icons.child_care_rounded,
        color: AppColors.blue,
      ),
      const SimplePage(
        title: 'Дневник',
        subtitle: 'Ежедневные заметки и события',
        icon: Icons.menu_book_rounded,
        color: AppColors.yellow,
      ),
      const SimplePage(
        title: 'Чаты',
        subtitle: 'Сообщения с детским садом',
        icon: Icons.chat_bubble_rounded,
        color: AppColors.pink,
      ),
      const SimplePage(
        title: 'Ещё',
        subtitle: 'Меню, календарь и настройки',
        icon: Icons.grid_view_rounded,
        color: AppColors.lavender,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: galleryOpen
            ? GalleryPage(
                onBack: () => setState(() => galleryOpen = false),
              )
            : pages[selected],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.nav,
        indicatorColor: AppColors.yellow,
        selectedIndex: selected,
        elevation: 0,
        height: 72,
        onDestinationSelected: (value) {
          setState(() {
            selected = value;
            galleryOpen = false;
          });
        },
        destinations: List.generate(
          titles.length,
          (i) => NavigationDestination(
            icon: Icon(icons[i]),
            selectedIcon: Icon(icons[i], color: AppColors.accent),
            label: titles[i],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onOpenGallery;

  const HomePage({super.key, required this.onOpenGallery});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Row(
          children: [
            const Text('🌈 ☀️', style: TextStyle(fontSize: 27)),
            const SizedBox(width: 9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'HAPPY DAY',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: AppColors.accent,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  'Play & Learn',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFE49B43),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: const BoxDecoration(
                color: AppColors.yellow,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.text,
                size: 22,
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const Text(
          'Добро пожаловать!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Всё самое важное о дне ребёнка — в одном месте.',
          style: TextStyle(
            fontSize: 15,
            height: 1.4,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 23),
        const InfoCard(
          color: AppColors.blue,
          icon: Icons.child_friendly_rounded,
          title: 'Посещаемость',
          text: 'Статус ребёнка будет отображаться здесь.',
        ),
        const InfoCard(
          color: AppColors.yellow,
          icon: Icons.restaurant_menu_rounded,
          title: 'Сегодня в садике',
          text: 'Завтрак • Игры • Прогулка • Обед • Тихий час',
        ),
        const InfoCard(
          color: AppColors.green,
          icon: Icons.calendar_month_rounded,
          title: 'Ближайшие события',
          text: 'Здесь будут объявления и события сада.',
        ),
        const InfoCard(
          color: AppColors.pink,
          icon: Icons.mail_rounded,
          title: 'Сообщения',
          text: 'Новые сообщения от детского сада появятся здесь.',
        ),
        InfoCard(
          color: AppColors.lavender,
          icon: Icons.photo_library_rounded,
          title: 'Фото и видео',
          text: 'Фотографии и видео из жизни ребёнка.',
          onTap: onOpenGallery,
          showArrow: true,
        ),
        const SizedBox(height: 12),
        const Text(
          'Демонстрационная версия',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: AppColors.muted),
        ),
      ],
    );
  }
}

class InfoCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String text;
  final VoidCallback? onTap;
  final bool showArrow;

  const InfoCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.text,
    this.onTap,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  size: 27,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      text,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              if (showArrow)
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 17,
                  color: AppColors.accent,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class GalleryPage extends StatelessWidget {
  final VoidCallback onBack;

  const GalleryPage({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            color: AppColors.accent,
          ),
          const SizedBox(height: 18),
          const Text(
            'Фото и видео',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Здесь будут появляться фотографии и видео из жизни ребёнка в садике.',
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 35),
          Center(
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.lavender,
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.photo_library_rounded,
                size: 58,
                color: AppColors.accent,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Галерея пока пустая',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Новые материалы появятся здесь.',
              style: TextStyle(color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const SimplePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(
                icon,
                size: 58,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 20),
            const Chip(
              label: Text('Демо-раздел'),
              backgroundColor: AppColors.yellow,
            ),
          ],
        ),
      ),
    );
  }
}
