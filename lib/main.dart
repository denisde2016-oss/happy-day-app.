
import 'package:flutter/material.dart';

void main() => runApp(const HappyDayApp());

class C {
  static const cream = Color(0xFFFFFBF3);
  static const blue = Color(0xFFE4F3FB);
  static const yellow = Color(0xFFFFF0C9);
  static const green = Color(0xFFE5F3E5);
  static const pink = Color(0xFFFCE8EE);
  static const purple = Color(0xFFEDE8FA);
  static const ink = Color(0xFF394B59);
  static const muted = Color(0xFF71818A);
  static const accent = Color(0xFF438EAD);
}

enum UserRole { owner, teacher, parent }

class HappyDayApp extends StatelessWidget {
  const HappyDayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HAPPY DAY Play & Learn',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: C.cream,
        colorScheme: ColorScheme.fromSeed(seedColor: C.accent),
        fontFamily: 'Roboto',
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
  UserRole role = UserRole.parent;
  int tab = 0;

  final icons = const [
    Icons.home_rounded,
    Icons.child_care_rounded,
    Icons.menu_book_rounded,
    Icons.chat_bubble_rounded,
    Icons.grid_view_rounded,
  ];

  final labels = const [
    'Главная',
    'Дети',
    'Дневник',
    'Чаты',
    'Ещё',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: C.cream,
        elevation: 0,
        title: const Row(
          children: [
            Text('🌈 ', style: TextStyle(fontSize: 25)),
            Text(
              'HAPPY DAY',
              style: TextStyle(
                color: C.accent,
                fontSize: 19,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<UserRole>(
            icon: const Icon(
              Icons.account_circle_rounded,
              color: C.accent,
              size: 30,
            ),
            tooltip: 'Сменить роль',
            onSelected: (value) {
              setState(() {
                role = value;
                tab = 0;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: UserRole.owner,
                child: Text('Дороти — Администратор'),
              ),
              PopupMenuItem(
                value: UserRole.teacher,
                child: Text('Воспитатель'),
              ),
              PopupMenuItem(
                value: UserRole.parent,
                child: Text('Родитель'),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            HomePage(role: role),
            ChildrenPage(role: role),
            DiaryPage(role: role),
            ChatsPage(role: role),
            MorePage(role: role),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFDCEEF6),
        indicatorColor: C.yellow,
        selectedIndex: tab,
        height: 70,
        onDestinationSelected: (value) {
          setState(() => tab = value);
        },
        destinations: List.generate(
          5,
          (i) => NavigationDestination(
            icon: Icon(icons[i]),
            selectedIcon: Icon(icons[i], color: C.accent),
            label: labels[i],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final UserRole role;
  const HomePage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final isParent = role == UserRole.parent;
    final isTeacher = role == UserRole.teacher;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
      children: [
        Center(
          child: Column(
            children: [
              const Text('☀️ 🌈', style: TextStyle(fontSize: 30)),
              const Text(
                'HAPPY DAY',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  color: C.accent,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                'Play & Learn',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.orange.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          isParent
              ? 'Добро пожаловать!'
              : isTeacher
                  ? 'Здравствуйте, воспитатель!'
                  : 'Панель управления',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: C.ink,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          isParent
              ? 'Всё самое важное о дне ребёнка — в одном месте.'
              : isTeacher
                  ? 'Ваши дети, занятия и ежедневные записи.'
                  : 'Добро пожаловать в управление HAPPY DAY.',
          style: const TextStyle(color: C.muted, fontSize: 14),
        ),
        const SizedBox(height: 18),
        if (isParent) ...[
          const InfoCard(
            color: C.blue,
            icon: Icons.child_friendly_rounded,
            title: 'Мой ребёнок',
            text: 'Миша · Статус: в садике',
          ),
          const InfoCard(
            color: C.yellow,
            icon: Icons.event_note_rounded,
            title: 'Сегодня в садике',
            text: 'Завтрак • Игры • Прогулка • Обед • Тихий час',
          ),
          const InfoCard(
            color: C.green,
            icon: Icons.calendar_month_rounded,
            title: 'Ближайшие события',
            text: 'Мероприятия и объявления детского сада.',
          ),
          const InfoCard(
            color: C.purple,
            icon: Icons.account_balance_wallet_rounded,
            title: 'Оплата',
            text: 'Текущая неделя и информация о балансе.',
          ),
          const InfoCard(
            color: C.pink,
            icon: Icons.mail_rounded,
            title: 'Сообщения',
            text: 'Новые сообщения от детского сада.',
          ),
          const GalleryCard(),
        ] else if (isTeacher) ...[
          const InfoCard(
            color: C.blue,
            icon: Icons.groups_rounded,
            title: 'Моя группа',
            text: 'Назначенные дети и их карточки.',
          ),
          const InfoCard(
            color: C.yellow,
            icon: Icons.check_circle_rounded,
            title: 'Посещаемость',
            text: 'Отметки прихода и ухода детей.',
          ),
          const InfoCard(
            color: C.green,
            icon: Icons.menu_book_rounded,
            title: 'Дневник группы',
            text: 'Питание, сон, занятия и заметки.',
          ),
          const InfoCard(
            color: C.pink,
            icon: Icons.warning_amber_rounded,
            title: 'Инциденты',
            text: 'Записи о событиях и уведомления родителей.',
          ),
        ] else ...[
          const InfoCard(
            color: C.blue,
            icon: Icons.groups_rounded,
            title: 'Дети',
            text: 'Карточки, группы и посещаемость.',
          ),
          const InfoCard(
            color: C.yellow,
            icon: Icons.people_alt_rounded,
            title: 'Сотрудники',
            text: 'Воспитатели и права доступа.',
          ),
          const InfoCard(
            color: C.green,
            icon: Icons.account_balance_wallet_rounded,
            title: 'Финансы',
            text: 'Оплаты и задолженности.',
          ),
          const InfoCard(
            color: C.pink,
            icon: Icons.settings_rounded,
            title: 'Управление садом',
            text: 'Настройки, календарь и объявления.',
          ),
        ],
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'Демонстрационная версия',
            style: TextStyle(color: Colors.black45, fontSize: 12),
          ),
        ),
      ],
    );
  }
}

class ChildrenPage extends StatelessWidget {
  final UserRole role;
  const ChildrenPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(
          title: 'Дети',
          subtitle: 'Карточки детей и информация о группе.',
          icon: Icons.child_care_rounded,
        ),
        if (role == UserRole.owner)
          const InfoCard(
            color: C.yellow,
            icon: Icons.person_add_alt_1_rounded,
            title: 'Добавить ребёнка',
            text: 'Создание новой карточки ребёнка.',
          ),
        if (role == UserRole.parent)
          const ChildCard(name: 'Миша', group: 'Моя группа'),
        if (role == UserRole.teacher) ...[
          const ChildCard(name: 'Ребёнок 1', group: 'Моя группа'),
          const ChildCard(name: 'Ребёнок 2', group: 'Моя группа'),
        ],
        if (role == UserRole.owner) ...[
          const ChildCard(name: 'Ребёнок 1', group: 'Группа 1'),
          const ChildCard(name: 'Ребёнок 2', group: 'Группа 1'),
          const ChildCard(name: 'Ребёнок 3', group: 'Группа 2'),
        ],
      ],
    );
  }
}

class ChildCard extends StatelessWidget {
  final String name;
  final String group;

  const ChildCard({
    super.key,
    required this.name,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: C.blue,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: const CircleAvatar(
          radius: 26,
          backgroundColor: Colors.white,
          child: Icon(Icons.child_care_rounded, color: C.accent),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('$group · Демонстрационная карточка'),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              title: name,
              icon: Icons.child_care_rounded,
              description:
                  'Дата рождения\n'
                  'Группа\n'
                  'Контакты родителей\n'
                  'Медицинская информация\n'
                  'Посещаемость',
            ),
          ),
        ),
      ),
    );
  }
}

class DiaryPage extends StatelessWidget {
  final UserRole role;
  const DiaryPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final entries = [
      ['Приход', 'Ребёнок пришёл в садик.', Icons.login_rounded],
      ['Завтрак', 'Завтрак в группе.', Icons.restaurant_rounded],
      ['Занятия', 'Игры и развивающие занятия.', Icons.palette_rounded],
      ['Прогулка', 'Время на свежем воздухе.', Icons.park_rounded],
      ['Обед', 'Обед в детском саду.', Icons.lunch_dining_rounded],
      ['Тихий час', 'Время отдыха и сна.', Icons.bedtime_rounded],
      ['Заметки', 'Дополнительная информация дня.', Icons.notes_rounded],
    ];

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(
          title: 'Дневник',
          subtitle: 'Ежедневные события и занятия.',
          icon: Icons.menu_book_rounded,
        ),
        if (role != UserRole.parent)
          const InfoCard(
            color: C.yellow,
            icon: Icons.edit_note_rounded,
            title: 'Новая запись',
            text: 'Добавление события в дневник ребёнка.',
          ),
        ...entries.map(
          (e) => InfoCard(
            color: C.blue,
            icon: e[2] as IconData,
            title: e[0] as String,
            text: e[1] as String,
          ),
        ),
      ],
    );
  }
}

class ChatsPage extends StatelessWidget {
  final UserRole role;
  const ChatsPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(
          title: 'Сообщения',
          subtitle: 'Общение семьи и детского сада.',
          icon: Icons.chat_bubble_rounded,
        ),
        const Card(
          color: C.blue,
          elevation: 0,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.home_rounded, color: C.accent),
            ),
            title: Text('Детский сад HAPPY DAY'),
            subtitle: Text('Здесь будет переписка с садом.'),
            trailing: Icon(Icons.chevron_right_rounded),
          ),
        ),
        const InfoCard(
          color: C.yellow,
          icon: Icons.attach_file_rounded,
          title: 'Вложения',
          text: 'Фото, PDF, документы и голосовые сообщения.',
        ),
        if (role == UserRole.owner)
          const InfoCard(
            color: C.green,
            icon: Icons.notifications_active_rounded,
            title: 'Новые сообщения',
            text: 'Уведомления о сообщениях родителей.',
          ),
      ],
    );
  }
}

class MorePage extends StatelessWidget {
  final UserRole role;
  const MorePage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final items = <List<String>>[
      ['Календарь', 'Календарь событий и мероприятий'],
      ['Меню', 'Завтрак, обед и полдник'],
      ['Посещаемость', 'Приход и уход детей'],
      ['Профиль', 'Личные данные и настройки'],
    ];

    if (role == UserRole.owner) {
      items.addAll([
        ['Финансы', 'Оплаты, баланс и задолженности'],
        ['Сотрудники', 'Управление воспитателями и доступом'],
        ['Настройки сада', 'Управление приложением'],
      ]);
    }

    if (role == UserRole.teacher) {
      items.addAll([
        ['Инциденты', 'События и уведомления родителей'],
        ['Моя группа', 'Назначенные дети'],
      ]);
    }

    if (role == UserRole.parent) {
      items.addAll([
        ['Доверенные лица', 'Разрешения на забор ребёнка'],
        ['Заявки', 'Дополнительное посещение и мероприятия'],
      ]);
    }

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading(
          title: 'Ещё',
          subtitle: 'Дополнительные разделы приложения.',
          icon: Icons.grid_view_rounded,
        ),
        ...items.asMap().entries.map((entry) {
          final item = entry.value;
          final colors = [
            C.blue,
            C.yellow,
            C.green,
            C.pink,
            C.purple,
          ];
          final symbols = [
            Icons.calendar_month_rounded,
            Icons.restaurant_menu_rounded,
            Icons.fact_check_rounded,
            Icons.person_rounded,
            Icons.settings_rounded,
          ];

          return Card(
            color: colors[entry.key % colors.length],
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 11),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Icon(
                symbols[entry.key % symbols.length],
                color: C.accent,
                size: 28,
              ),
              title: Text(
                item[0],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item[1]),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      title: item[0],
                      icon: symbols[entry.key % symbols.length],
                      description: item[1],
                    ),
                  ),
                );
              },
            ),
          );
        }),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'HAPPY DAY Play & Learn',
            style: TextStyle(
              color: C.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

class GalleryCard extends StatelessWidget {
  const GalleryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: C.purple,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const DetailPage(
                title: 'Фото и видео',
                icon: Icons.photo_library_rounded,
                description:
                    'Галерея фотографий и видео из жизни детского сада.',
              ),
            ),
          );
        },
        child: const Padding(
          padding: EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(
                Icons.photo_library_rounded,
                size: 32,
                color: C.accent,
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Фото и видео',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: C.ink,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Моменты из жизни детского сада.',
                      style: TextStyle(
                        fontSize: 14,
                        color: C.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: C.accent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const PageHeading({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: C.blue,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              icon,
              color: C.accent,
              size: 29,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: C.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: C.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String text;

  const InfoCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 30,
              color: C.accent,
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
                      fontWeight: FontWeight.bold,
                      color: C.ink,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 14,
                      color: C.ink,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const DetailPage({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.cream,
      appBar: AppBar(
        backgroundColor: C.cream,
        title: Text(
          title,
          style: const TextStyle(
            color: C.ink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: Text(
              '🌈 HAPPY DAY',
              style: TextStyle(
                color: C.accent,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: C.blue,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 62,
                  color: C.accent,
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: C.ink,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: C.ink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Chip(
              avatar: Icon(
                Icons.info_outline_rounded,
                size: 18,
              ),
              label: Text('Демонстрационный раздел'),
              backgroundColor: C.yellow,
            ),
          ),
        ],
      ),
    );
  }
}
