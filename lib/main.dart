import 'package:flutter/material.dart';

void main() => runApp(const HappyDayApp());

class HDColors {
  static const cream = Color(0xFFFFFBF4);
  static const ink = Color(0xFF394B59);
  static const muted = Color(0xFF7B8990);
  static const blue = Color(0xFFE5F3FA);
  static const yellow = Color(0xFFFFF1CC);
  static const green = Color(0xFFE7F2E5);
  static const pink = Color(0xFFFBE8ED);
  static const lilac = Color(0xFFEEEAF8);
  static const peach = Color(0xFFFBEBDD);
  static const accent = Color(0xFF438EAD);
  static const brown = Color(0xFFB87948);
  static const white = Colors.white;
}

enum UserRole { owner, teacher, parent }

class ChildRecord {
  ChildRecord({required this.name, required this.age, required this.group, this.present = true, this.note = 'Хорошее настроение'});
  String name;
  String age;
  String group;
  bool present;
  String note;
}

class DiaryRecord {
  DiaryRecord(this.title, this.detail, this.time, this.icon);
  String title;
  String detail;
  String time;
  IconData icon;
}

class ChatRecord {
  ChatRecord(this.text, this.time, this.fromParent);
  String text;
  String time;
  bool fromParent;
}

class EventRecord {
  EventRecord(this.title, this.date, this.detail);
  String title;
  String date;
  String detail;
}

class GalleryRecord {
  GalleryRecord(this.caption, this.date);
  String caption;
  String date;
}

class HappyDayApp extends StatelessWidget {
  const HappyDayApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'HAPPY DAY Play & Learn',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: HDColors.cream,
          colorScheme: ColorScheme.fromSeed(seedColor: HDColors.accent),
          appBarTheme: const AppBarTheme(backgroundColor: HDColors.cream, foregroundColor: HDColors.ink, elevation: 0),
          snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: HDColors.ink, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        ),
        home: const HomeShell(),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  UserRole role = UserRole.parent;
  int tab = 0;
  final List<ChildRecord> children = [
    ChildRecord(name: 'Миша', age: '4 года', group: 'Младшая группа'),
    ChildRecord(name: 'София', age: '3 года', group: 'Младшая группа', present: false, note: 'Сегодня отсутствует'),
    ChildRecord(name: 'Артём', age: '4 года', group: 'Старшая группа'),
    ChildRecord(name: 'Эмма', age: '2 года', group: 'Младшая группа'),
  ];
  final List<DiaryRecord> diary = [
    DiaryRecord('Приход', 'Миша пришёл в садик', '8:42', Icons.login_rounded),
    DiaryRecord('Завтрак', 'Овсяная каша и банан · съел всё', '9:00', Icons.restaurant_rounded),
    DiaryRecord('Занятие', 'Рисовали зимний лес', '10:15', Icons.palette_rounded),
    DiaryRecord('Прогулка', 'Играли на свежем воздухе', '11:20', Icons.park_rounded),
  ];
  final List<ChatRecord> messages = [
    ChatRecord('Доброе утро! Сегодня у детей творческое занятие 🌈', '09:10', false),
    ChatRecord('Спасибо! Миша будет рад 😊', '09:24', true),
  ];
  final List<EventRecord> events = [
    EventRecord('Новогодний праздник', '30 декабря', 'Праздничное утро в HAPPY DAY'),
    EventRecord('Зимняя фотосессия', '5 января', 'Небольшая тематическая фотосессия'),
    EventRecord('День открытых дверей', '12 января', 'Встреча с семьями'),
  ];
  final List<GalleryRecord> gallery = [
    GalleryRecord('Весёлое утро в HAPPY DAY', 'Сегодня'),
    GalleryRecord('Творческое занятие', 'Сегодня'),
    GalleryRecord('Прогулка', 'Вчера'),
  ];
  final List<String> menu = ['Завтрак · овсяная каша, банан', 'Обед · овощной суп, курица с рисом', 'Полдник · йогурт и фрукты'];
  final List<String> staff = ['Алина · владелица и администратор', 'Воспитатель 1 · 8:30–16:00'];
  final List<String> incidents = [];
  double weeklyRate = 185;
  double paid = 185;
  String language = 'Русский';

  bool get owner => role == UserRole.owner;
  bool get teacher => role == UserRole.teacher;
  bool get parent => role == UserRole.parent;
  String get roleLabel => owner ? 'Дороти · Администратор' : teacher ? 'Воспитатель' : 'Родитель';

  void notify(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  void openModule(String title) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ModuleScreen(
      title: title, role: role, children: children, diary: diary, messages: messages,
      events: events, gallery: gallery, menu: menu, staff: staff, incidents: incidents,
      weeklyRate: weeklyRate, paid: paid, language: language,
      onRefresh: () => setState(() {}),
      onAddChild: (v) => setState(() => children.add(ChildRecord(name: v, age: '3 года', group: 'Новая группа'))),
      onAddDiary: (title, detail) => setState(() => diary.add(DiaryRecord(title, detail, TimeOfDay.now().format(context), Icons.event_note_rounded))),
      onAddMessage: (v) => setState(() => messages.add(ChatRecord(v, TimeOfDay.now().format(context), parent))),
      onAddEvent: (v, date) => setState(() => events.add(EventRecord(v, date, 'Новое событие детского сада'))),
      onAddGallery: (v) => setState(() => gallery.add(GalleryRecord(v, 'Только что'))),
      onAddMenu: (v) => setState(() => menu.add(v)),
      onAddStaff: (v) => setState(() => staff.add(v)),
      onAddIncident: (v) => setState(() => incidents.add(v)),
      onPayment: (v) => setState(() => paid = (paid + v).clamp(0, weeklyRate).toDouble()),
      onRate: (v) => setState(() => weeklyRate = v),
      onLanguage: (v) => setState(() => language = v),
    )));
  }

  @override
  Widget build(BuildContext context) {
    const destinations = [
      NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Главная'),
      NavigationDestination(icon: Icon(Icons.child_care_rounded), label: 'Дети'),
      NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Дневник'),
      NavigationDestination(icon: Icon(Icons.chat_bubble_rounded), label: 'Чаты'),
      NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Ещё'),
    ];
    final pages = [_home(), _childrenTab(), _diaryTab(), _chatTab(), _moreTab()];
    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [Text('🌈 ', style: TextStyle(fontSize: 22)), Text('HAPPY DAY', style: TextStyle(color: HDColors.accent, fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 18))]),
        actions: [
          IconButton(onPressed: () => openModule('Уведомления'), icon: const Icon(Icons.notifications_none_rounded, color: HDColors.accent)),
          PopupMenuButton<UserRole>(
            tooltip: 'Сменить роль', icon: const Icon(Icons.account_circle_rounded, color: HDColors.accent, size: 29),
            onSelected: (v) => setState(() { role = v; tab = 0; }),
            itemBuilder: (_) => const [
              PopupMenuItem(value: UserRole.owner, child: Text('Дороти — Администратор')),
              PopupMenuItem(value: UserRole.teacher, child: Text('Воспитатель')),
              PopupMenuItem(value: UserRole.parent, child: Text('Родитель')),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        height: 69, backgroundColor: const Color(0xFFDDEEF5), indicatorColor: HDColors.yellow,
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: destinations,
      ),
    );
  }

  Widget _home() {
    if (parent) {
      return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
        const BrandHeader(),
        const WelcomePanel(title: 'Добро пожаловать!', subtitle: 'Всё самое важное о дне Миши — в одном месте.'),
        const SectionHeading('Мой день'),
        _tileGrid([
          TileInfo('Мой ребёнок', 'Миша · В садике', Icons.child_friendly_rounded, HDColors.blue, 'Карточка ребёнка'),
          TileInfo('Сегодня в садике', 'Как проходит день', Icons.wb_sunny_rounded, HDColors.yellow, 'Дневник'),
          TileInfo('Календарь', 'Ближайшие события', Icons.calendar_month_rounded, HDColors.green, 'Календарь'),
          TileInfo('Оплата', 'Остаток ${money(weeklyRate - paid)}', Icons.account_balance_wallet_rounded, HDColors.lilac, 'Оплата'),
          TileInfo('Сообщения', '${messages.length} сообщения', Icons.mail_rounded, HDColors.pink, 'Сообщения'),
        ]),
        const SizedBox(height: 8),
        WideTile(title: 'Фото и видео', subtitle: 'Галерея детского сада', icon: Icons.photo_library_rounded, color: HDColors.lilac, onTap: () => openModule('Фото и видео')),
      ]);
    }
    if (teacher) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        const BrandHeader(),
        const WelcomePanel(title: 'Здравствуйте!', subtitle: 'Ваша группа, занятия и ежедневные записи.'),
        _tileGrid([
          TileInfo('Моя группа', 'Дети на сегодня', Icons.groups_rounded, HDColors.blue, 'Моя группа'),
          TileInfo('Посещаемость', 'Приход и уход', Icons.fact_check_rounded, HDColors.yellow, 'Посещаемость'),
          TileInfo('Дневник группы', 'Записи за сегодня', Icons.menu_book_rounded, HDColors.green, 'Дневник'),
          TileInfo('Меню', 'Питание детей', Icons.restaurant_menu_rounded, HDColors.pink, 'Меню'),
          TileInfo('Инциденты', 'Записи и уведомления', Icons.health_and_safety_rounded, HDColors.lilac, 'Инциденты'),
          TileInfo('Календарь', 'События сада', Icons.calendar_month_rounded, HDColors.blue, 'Календарь'),
        ]),
      ]);
    }
    return ListView(padding: const EdgeInsets.all(16), children: [
      const BrandHeader(),
      const WelcomePanel(title: 'Панель управления', subtitle: 'Добро пожаловать в управление HAPPY DAY.'),
      const SectionHeading('Основные разделы'),
      _tileGrid([
        TileInfo('Дети', 'Карточки и семьи', Icons.child_care_rounded, HDColors.blue, 'Дети'),
        TileInfo('Сотрудники', 'Команда сада', Icons.people_alt_rounded, HDColors.yellow, 'Сотрудники'),
        TileInfo('Посещаемость', 'Кто сегодня в садике', Icons.fact_check_rounded, HDColors.green, 'Посещаемость'),
        TileInfo('Финансы', 'Недельные платежи', Icons.account_balance_wallet_rounded, HDColors.lilac, 'Финансы'),
        TileInfo('Дневник', 'Ежедневные записи', Icons.menu_book_rounded, HDColors.pink, 'Дневник'),
        TileInfo('Сообщения', 'Связь с семьями', Icons.chat_rounded, HDColors.blue, 'Сообщения'),
        TileInfo('Меню', 'Питание на завтра', Icons.restaurant_menu_rounded, HDColors.yellow, 'Меню'),
        TileInfo('Календарь', 'События и закрытия', Icons.calendar_month_rounded, HDColors.green, 'Календарь'),
        TileInfo('Фото и видео', 'Галерея сада', Icons.photo_library_rounded, HDColors.lilac, 'Фото и видео'),
        TileInfo('Архив и история', 'Прошлые записи', Icons.inventory_2_rounded, HDColors.pink, 'Архив и история'),
        TileInfo('Настройки', 'Параметры приложения', Icons.settings_rounded, HDColors.blue, 'Настройки'),
        TileInfo('Инциденты', 'События и меры', Icons.health_and_safety_rounded, HDColors.yellow, 'Инциденты'),
      ]),
    ]);
  }

  Widget _childrenTab() => ModuleLauncher(title: parent ? 'Мой ребёнок' : teacher ? 'Моя группа' : 'Дети', subtitle: 'Карточки детей и информация о группе', icon: Icons.child_care_rounded, tiles: [
    TileInfo('Карточки детей', 'Профили и контакты', Icons.badge_rounded, HDColors.blue, parent ? 'Карточка ребёнка' : teacher ? 'Моя группа' : 'Дети'),
    TileInfo('Посещаемость', 'Статусы на сегодня', Icons.fact_check_rounded, HDColors.green, 'Посещаемость'),
    if (!parent) TileInfo('Добавить ребёнка', 'Новая карточка', Icons.person_add_alt_1_rounded, HDColors.yellow, 'Добавить ребёнка'),
    if (owner) TileInfo('Архив', 'Неактивные карточки', Icons.inventory_2_rounded, HDColors.lilac, 'Архив и история'),
  ], onOpen: openModule);

  Widget _diaryTab() => ModuleLauncher(title: 'Дневник', subtitle: 'События сегодняшнего дня', icon: Icons.menu_book_rounded, tiles: [
    TileInfo('Лента дня', 'Приход, питание, занятия', Icons.timeline_rounded, HDColors.green, 'Дневник'),
    TileInfo('Сон и отдых', 'Начало, конец и длительность', Icons.bedtime_rounded, HDColors.lilac, 'Дневник'),
    TileInfo('Питание', 'Завтрак, обед и полдник', Icons.restaurant_rounded, HDColors.yellow, 'Меню'),
    if (!parent) TileInfo('Добавить запись', 'Новое событие', Icons.add_circle_outline_rounded, HDColors.blue, 'Новая запись дневника'),
  ], onOpen: openModule);

  Widget _chatTab() => ModuleLauncher(title: 'Сообщения', subtitle: 'Личная связь семьи с детским садом', icon: Icons.chat_rounded, tiles: [
    TileInfo('Чат с детским садом', '${messages.length} сообщений', Icons.forum_rounded, HDColors.blue, 'Сообщения'),
    if (owner) TileInfo('Массовое сообщение', 'Несколько семей · отдельные чаты', Icons.campaign_rounded, HDColors.yellow, 'Массовые сообщения'),
    if (owner) TileInfo('Объявления', 'Важная информация для всех', Icons.announcement_rounded, HDColors.pink, 'Объявления'),
  ], onOpen: openModule);

  Widget _moreTab() {
    final items = <TileInfo>[
      TileInfo('Календарь', 'События и дни посещения', Icons.calendar_month_rounded, HDColors.blue, 'Календарь'),
      TileInfo('Меню', 'Рацион детского сада', Icons.restaurant_menu_rounded, HDColors.yellow, 'Меню'),
      TileInfo('Посещаемость', 'Приход и уход', Icons.fact_check_rounded, HDColors.green, 'Посещаемость'),
      TileInfo('Фото и видео', 'Галерея', Icons.photo_library_rounded, HDColors.lilac, 'Фото и видео'),
      TileInfo('Профиль', 'Личные данные', Icons.person_rounded, HDColors.pink, 'Профиль'),
    ];
    if (owner) items.addAll([
      TileInfo('Финансы', 'Оплаты и остатки', Icons.account_balance_wallet_rounded, HDColors.lilac, 'Финансы'),
      TileInfo('Сотрудники', 'Команда и часы', Icons.people_alt_rounded, HDColors.yellow, 'Сотрудники'),
      TileInfo('Архив и история', 'Архивные записи', Icons.inventory_2_rounded, HDColors.green, 'Архив и история'),
      TileInfo('Настройки сада', 'Язык и параметры', Icons.settings_rounded, HDColors.blue, 'Настройки'),
      TileInfo('Инциденты', 'Записи о событиях', Icons.health_and_safety_rounded, HDColors.pink, 'Инциденты'),
    ]);
    if (teacher) items.addAll([
      TileInfo('Инциденты', 'Записи о событиях', Icons.health_and_safety_rounded, HDColors.pink, 'Инциденты'),
      TileInfo('Моя группа', 'Дети на сегодня', Icons.groups_rounded, HDColors.green, 'Моя группа'),
    ]);
    if (parent) items.addAll([
      TileInfo('Доверенные лица', 'Представители ребёнка', Icons.family_restroom_rounded, HDColors.green, 'Доверенные лица'),
      TileInfo('Заявки', 'Дополнительное посещение', Icons.assignment_turned_in_rounded, HDColors.yellow, 'Заявки'),
      TileInfo('Оплата', 'Состояние недельной оплаты', Icons.account_balance_wallet_rounded, HDColors.lilac, 'Оплата'),
    ]);
    return ModuleLauncher(title: 'Ещё', subtitle: 'Дополнительные разделы · $roleLabel', icon: Icons.grid_view_rounded, tiles: items, onOpen: openModule);
  }

  Widget _tileGrid(List<TileInfo> tiles) => GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: tiles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 11, mainAxisSpacing: 11, childAspectRatio: 1.28),
        itemBuilder: (context, index) => TileCard(info: tiles[index], onTap: () => openModule(tiles[index].route)),
      );
}

String money(double value) => '\$${value.toStringAsFixed(2)}';

class TileInfo {
  const TileInfo(this.title, this.subtitle, this.icon, this.color, this.route);
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;
}

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.only(top: 5, bottom: 16),
        child: Column(children: [Text('☀️ 🌈', style: TextStyle(fontSize: 27)), Text('HAPPY DAY', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: HDColors.accent, letterSpacing: 1.2)), Text('Play & Learn', style: TextStyle(color: HDColors.brown, fontWeight: FontWeight.bold, fontSize: 15))]),
      );
}

class WelcomePanel extends StatelessWidget {
  const WelcomePanel({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 17), padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: HDColors.peach, borderRadius: BorderRadius.circular(22)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: HDColors.ink)), const SizedBox(height: 5), Text(subtitle, style: const TextStyle(color: HDColors.ink, height: 1.35))]),
      );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 11), child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: HDColors.ink)));
}

class TileCard extends StatelessWidget {
  const TileCard({super.key, required this.info, required this.onTap});
  final TileInfo info;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
        color: info.color, borderRadius: BorderRadius.circular(21),
        child: InkWell(borderRadius: BorderRadius.circular(21), onTap: onTap, child: Padding(
          padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(info.icon, size: 29, color: HDColors.accent),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(info.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: HDColors.ink)), const SizedBox(height: 3), Text(info.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, color: HDColors.muted))]),
            const Align(alignment: Alignment.bottomRight, child: Icon(Icons.arrow_forward_rounded, size: 17, color: HDColors.accent)),
          ]),
        )),
      );
}

class WideTile extends StatelessWidget {
  const WideTile({super.key, required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(color: color, borderRadius: BorderRadius.circular(20), child: InkWell(borderRadius: BorderRadius.circular(20), onTap: onTap, child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [Icon(icon, color: HDColors.accent, size: 30), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: HDColors.ink)), Text(subtitle, style: const TextStyle(fontSize: 12, color: HDColors.muted))])), const Icon(Icons.arrow_forward_rounded, color: HDColors.accent)]))));
}

class ModuleLauncher extends StatelessWidget {
  const ModuleLauncher({super.key, required this.title, required this.subtitle, required this.icon, required this.tiles, required this.onOpen});
  final String title, subtitle;
  final IconData icon;
  final List<TileInfo> tiles;
  final ValueChanged<String> onOpen;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
        PageHeading(title: title, subtitle: subtitle, icon: icon),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: tiles.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 11, mainAxisSpacing: 11, childAspectRatio: 1.28), itemBuilder: (context, index) => TileCard(info: tiles[index], onTap: () => onOpen(tiles[index].route))),
      ]);
}

class PageHeading extends StatelessWidget {
  const PageHeading({super.key, required this.title, required this.subtitle, required this.icon});
  final String title, subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 18), child: Row(children: [Container(width: 50, height: 50, decoration: BoxDecoration(color: HDColors.blue, borderRadius: BorderRadius.circular(17)), child: Icon(icon, color: HDColors.accent, size: 27)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: HDColors.ink)), Text(subtitle, style: const TextStyle(fontSize: 12, color: HDColors.muted))]))]));
}

class ModuleScreen extends StatefulWidget {
  const ModuleScreen({super.key, required this.title, required this.role, required this.children, required this.diary, required this.messages, required this.events, required this.gallery, required this.menu, required this.staff, required this.incidents, required this.weeklyRate, required this.paid, required this.language, required this.onRefresh, required this.onAddChild, required this.onAddDiary, required this.onAddMessage, required this.onAddEvent, required this.onAddGallery, required this.onAddMenu, required this.onAddStaff, required this.onAddIncident, required this.onPayment, required this.onRate, required this.onLanguage});
  final String title;
  final UserRole role;
  final List<ChildRecord> children;
  final List<DiaryRecord> diary;
  final List<ChatRecord> messages;
  final List<EventRecord> events;
  final List<GalleryRecord> gallery;
  final List<String> menu, staff, incidents;
  final double weeklyRate, paid;
  final String language;
  final VoidCallback onRefresh;
  final ValueChanged<String> onAddChild, onAddGallery, onAddMenu, onAddStaff, onAddIncident;
  final void Function(String, String) onAddDiary, onAddEvent;
  final ValueChanged<String> onAddMessage;
  final ValueChanged<double> onPayment, onRate;
  final ValueChanged<String> onLanguage;
  @override
  State<ModuleScreen> createState() => _ModuleScreenState();
}

class _ModuleScreenState extends State<ModuleScreen> {
  final TextEditingController messageController = TextEditingController();
  bool get owner => widget.role == UserRole.owner;
  bool get teacher => widget.role == UserRole.teacher;
  bool get parent => widget.role == UserRole.parent;
  @override
  void dispose() { messageController.dispose(); super.dispose(); }

  void toast(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  void addText(String title, String hint, ValueChanged<String> save) {
    final controller = TextEditingController();
    showDialog(context: context, builder: (dialogContext) => AlertDialog(
      backgroundColor: HDColors.cream, title: Text(title), content: TextField(controller: controller, autofocus: true, decoration: InputDecoration(hintText: hint)),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Отмена')), FilledButton(onPressed: () { final value = controller.text.trim(); if (value.isNotEmpty) { save(value); setState(() {}); } Navigator.pop(dialogContext); }, child: const Text('Сохранить'))],
    ));
  }
  void addTwo(String title, String hint1, String hint2, void Function(String, String) save) {
    final first = TextEditingController(); final second = TextEditingController();
    showDialog(context: context, builder: (dialogContext) => AlertDialog(
      backgroundColor: HDColors.cream, title: Text(title), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: first, decoration: InputDecoration(hintText: hint1)), TextField(controller: second, decoration: InputDecoration(hintText: hint2))]),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Отмена')), FilledButton(onPressed: () { if (first.text.trim().isNotEmpty) save(first.text.trim(), second.text.trim().isEmpty ? 'Дата уточняется' : second.text.trim()); Navigator.pop(dialogContext); setState(() {}); }, child: const Text('Сохранить'))],
    ));
  }
  Widget actionButton(String label, VoidCallback onPressed) => Padding(padding: const EdgeInsets.only(bottom: 13), child: FilledButton.icon(onPressed: onPressed, icon: const Icon(Icons.add_rounded), label: Text(label)));
  Widget infoCard(String title, String subtitle, IconData icon, Color color, {Widget? trailing, VoidCallback? onTap}) => Container(
    margin: const EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(18)),
    child: ListTile(onTap: onTap, contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4), leading: Icon(icon, color: HDColors.accent, size: 27), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: HDColors.ink)), subtitle: Text(subtitle, style: const TextStyle(color: HDColors.muted, fontSize: 12)), trailing: trailing),
  );
  Widget sectionGrid(List<TileInfo> items) => GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: items.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.35), itemBuilder: (context, index) => TileCard(info: items[index], onTap: () => toast('${items[index].title} · демонстрационный раздел')));
  Widget pageNote(String text) => Padding(padding: const EdgeInsets.only(top: 8, bottom: 18), child: Text(text, style: const TextStyle(color: HDColors.muted, fontSize: 11.5, height: 1.4)));

  @override
  Widget build(BuildContext context) {
    final content = _content();
    return Scaffold(backgroundColor: HDColors.cream, appBar: AppBar(title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w800)), backgroundColor: HDColors.cream), body: ListView(padding: const EdgeInsets.all(16), children: [const Center(child: Text('🌈 HAPPY DAY  ·  Play & Learn', style: TextStyle(color: HDColors.accent, fontWeight: FontWeight.w900, letterSpacing: .5))), const SizedBox(height: 15), ...content]));
  }

  List<Widget> _content() {
    switch (widget.title) {
      case 'Дети':
      case 'Моя группа':
      case 'Карточка ребёнка':
        return _childrenPage();
      case 'Добавить ребёнка':
        return [const PageHeading(title: 'Новый ребёнок', subtitle: 'Демонстрационная карточка', icon: Icons.person_add_alt_1_rounded), actionButton('Создать карточку', () => addText('Добавить ребёнка', 'Имя ребёнка', widget.onAddChild))];
      case 'Посещаемость':
        return _attendancePage();
      case 'Дневник':
        return _diaryPage();
      case 'Новая запись дневника':
        return [const PageHeading(title: 'Новая запись', subtitle: 'Добавить событие в дневник', icon: Icons.edit_note_rounded), actionButton('Создать запись', () => addTwo('Новая запись', 'Название события', 'Описание', widget.onAddDiary))];
      case 'Меню':
        return _menuPage();
      case 'Календарь':
      case 'Заявки':
        return _calendarPage();
      case 'Сообщения':
      case 'Массовые сообщения':
      case 'Объявления':
        return _chatPage();
      case 'Фото и видео':
        return _galleryPage();
      case 'Оплата':
      case 'Финансы':
        return _financePage();
      case 'Сотрудники':
        return _staffPage();
      case 'Настройки':
      case 'Профиль':
        return _settingsPage();
      case 'Инциденты':
        return _incidentPage();
      case 'Архив и история':
      case 'Уведомления':
      case 'Доверенные лица':
        return _genericPage();
      default:
        return _genericPage();
    }
  }

  List<Widget> _childrenPage() => [
    PageHeading(title: widget.title, subtitle: 'Карточки детей · тестовые данные', icon: Icons.child_care_rounded),
    if (owner) actionButton('Добавить ребёнка', () => addText('Новый ребёнок', 'Имя ребёнка', widget.onAddChild)),
    sectionGrid([
      TileInfo('Всего детей', '${widget.children.length} карточки', Icons.groups_rounded, HDColors.blue, ''),
      TileInfo('Сегодня в садике', '${widget.children.where((c) => c.present).length} ребёнка', Icons.check_circle_rounded, HDColors.green, ''),
    ]),
    const SizedBox(height: 14), const SectionHeading('Список детей'),
    ...widget.children.where((c) => !parent || c.name == 'Миша').map(_childCard),
    pageNote('Используются вымышленные демонстрационные данные. Настоящие профили и контакты подключаются после создания защищённой базы данных.'),
  ];

  Widget _childCard(ChildRecord child) => infoCard(
        child.name,
        '${child.age} · ${child.group} · ${child.present ? 'В садике' : 'Не пришёл'}',
        Icons.face_rounded,
        child.present ? HDColors.blue : HDColors.pink,
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(child.name),
            content: Text('Возраст: ${child.age}\nГруппа: ${child.group}\nСтатус: ${child.present ? 'В садике' : 'Не пришёл'}\nЗаметка: ${child.note}'),
            actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Закрыть'))],
          ),
        ),
      );

  List<Widget> _attendancePage() => [
    const PageHeading(title: 'Посещаемость', subtitle: 'Статусы прихода и ухода · сегодня', icon: Icons.fact_check_rounded),
    sectionGrid([TileInfo('В садике', '${widget.children.where((c) => c.present).length}', Icons.check_circle_rounded, HDColors.green, ''), TileInfo('Отсутствуют', '${widget.children.where((c) => !c.present).length}', Icons.event_busy_rounded, HDColors.pink, '')]),
    const SizedBox(height: 14), const SectionHeading('Дети сегодня'),
    ...widget.children.where((c) => !parent || c.name == 'Миша').map((c) => infoCard(c.name, c.present ? 'В садике · отметка демонстрационная' : 'Не пришёл', Icons.child_care_rounded, c.present ? HDColors.green : HDColors.pink, trailing: owner || teacher ? Switch(value: c.present, onChanged: (v) { setState(() => c.present = v); widget.onRefresh(); }) : null)),
    pageNote('В настоящем приложении время прихода и ухода будет фиксироваться автоматически. В демоверсии переключатель меняет тестовый статус.'),
  ];

  List<Widget> _diaryPage() => [
    const PageHeading(title: 'Дневник за сегодня', subtitle: 'Лента дня ребёнка', icon: Icons.menu_book_rounded),
    if (!parent) actionButton('Добавить запись', () => addTwo('Новая запись дневника', 'Событие', 'Подробности', widget.onAddDiary)),
    sectionGrid([TileInfo('Питание', 'Завтрак · обед · полдник', Icons.restaurant_rounded, HDColors.yellow, ''), TileInfo('Сон', 'Начало · конец · длительность', Icons.bedtime_rounded, HDColors.lilac, '')]),
    const SizedBox(height: 16), const SectionHeading('Хронология'),
    ...widget.diary.map(_diaryEntry),
    pageNote('Родители видят дневник только своего ребёнка и только за текущий день. Записи демонстрационные.'),
  ];

  Widget _diaryEntry(DiaryRecord entry) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 48, child: Text(entry.time, style: const TextStyle(fontSize: 12, color: HDColors.muted, fontWeight: FontWeight.w700))),
          Column(children: [
            Container(width: 36, height: 36, decoration: const BoxDecoration(color: HDColors.green, shape: BoxShape.circle), child: Icon(entry.icon, color: HDColors.accent, size: 19)),
            Container(width: 2, height: 48, color: HDColors.green),
          ]),
          const SizedBox(width: 10),
          Expanded(child: Container(
            margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: HDColors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(entry.title, style: const TextStyle(fontWeight: FontWeight.w800, color: HDColors.ink)),
              const SizedBox(height: 4), Text(entry.detail, style: const TextStyle(color: HDColors.muted, fontSize: 12)),
            ]),
          )),
        ],
      );

  List<Widget> _menuPage() => [
    const PageHeading(title: 'Меню детского сада', subtitle: 'Питание на следующий день', icon: Icons.restaurant_menu_rounded),
    if (owner) actionButton('Добавить блюдо', () => addText('Добавить приём пищи', 'Например: Завтрак — каша и банан', widget.onAddMenu)),
    sectionGrid([TileInfo('Завтрак', 'Утренний приём пищи', Icons.free_breakfast_rounded, HDColors.yellow, ''), TileInfo('Обед', 'Горячее питание', Icons.soup_kitchen_rounded, HDColors.peach, ''), TileInfo('Полдник', 'Лёгкий перекус', Icons.local_cafe_rounded, HDColors.green, '')]),
    const SizedBox(height: 15), const SectionHeading('Меню на завтра'),
    ...widget.menu.map((v) => infoCard(v, 'Общее меню для всех детей', Icons.restaurant_rounded, HDColors.yellow)),
    pageNote('Меню заполняется один раз на следующий день. История меню и push-публикация в этой версии не подключены.'),
  ];

  List<Widget> _calendarPage() => [
    const PageHeading(title: 'Календарь', subtitle: 'События и план посещения', icon: Icons.calendar_month_rounded),
    if (owner) actionButton('Добавить событие', () => addTwo('Новое событие', 'Название события', 'Дата', widget.onAddEvent)),
    _calendarPreview(), const SizedBox(height: 16), const SectionHeading('Ближайшие события'),
    ...widget.events.map((e) => infoCard(e.title, '${e.date} · ${e.detail}', Icons.event_rounded, HDColors.green, trailing: parent ? TextButton(onPressed: () => toast('Заявка отправлена (демо)'), child: const Text('Участвуем')) : const Icon(Icons.chevron_right_rounded))),
    if (parent) actionButton('Запросить дополнительный день', () => toast('Запрос отправлен Дороти (демо)')),
    pageNote('Календарная неделя начинается с понедельника. Полная синхронизация расписания появится после подключения базы данных.'),
  ];

  Widget _calendarPreview() {
    const labels = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: HDColors.white, borderRadius: BorderRadius.circular(19)),
      child: Column(children: [
        const Text('Декабрь 2026', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: HDColors.ink)),
        const SizedBox(height: 10),
        Row(children: labels.map((label) => Expanded(child: Center(child: Text(label, style: const TextStyle(color: HDColors.muted, fontSize: 11, fontWeight: FontWeight.bold))))).toList()),
        const SizedBox(height: 8),
        ...List.generate(5, (row) => Row(children: List.generate(7, (column) {
          final day = row * 7 + column + 1;
          final marked = day == 30 || day == 5;
          return Expanded(child: Container(
            margin: const EdgeInsets.all(3), height: 34,
            decoration: BoxDecoration(color: marked ? HDColors.green : HDColors.cream, borderRadius: BorderRadius.circular(10)),
            child: Center(child: Text('$day', style: TextStyle(color: marked ? HDColors.accent : HDColors.ink, fontWeight: marked ? FontWeight.w800 : FontWeight.normal))),
          ));
        }))),
      ]),
    );
  }

  List<Widget> _chatPage() => [
    const PageHeading(title: 'Детский сад HAPPY DAY', subtitle: 'Личная переписка с семьёй', icon: Icons.chat_rounded),
    ...widget.messages.map((m) => Align(alignment: m.fromParent ? Alignment.centerRight : Alignment.centerLeft, child: Container(constraints: const BoxConstraints(maxWidth: 300), margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: m.fromParent ? HDColors.blue : HDColors.green, borderRadius: BorderRadius.circular(17)), child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Align(alignment: Alignment.centerLeft, child: Text(m.text, style: const TextStyle(color: HDColors.ink))), const SizedBox(height: 4), Text(m.time, style: const TextStyle(fontSize: 10, color: HDColors.muted))])))),
    const SizedBox(height: 6),
    if (owner || parent) Row(children: [Expanded(child: TextField(controller: messageController, decoration: InputDecoration(hintText: 'Написать сообщение…', filled: true, fillColor: HDColors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), IconButton(onPressed: () { final text = messageController.text.trim(); if (text.isNotEmpty) { widget.onAddMessage(text); messageController.clear(); setState(() {}); } }, icon: const Icon(Icons.send_rounded, color: HDColors.accent))]),
    if (owner && widget.title == 'Массовые сообщения') actionButton('Создать массовое сообщение', () => addText('Сообщение для родителей', 'Текст объявления', (v) => toast('Черновик подготовлен: $v'))),
    pageNote('Демонстрационная переписка хранится только в памяти приложения. Фото, PDF, голосовые сообщения и push подключаются на серверном этапе.'),
  ];

  List<Widget> _galleryPage() => [
    const PageHeading(title: 'Фото и видео', subtitle: 'Галерея публикаций детского сада', icon: Icons.photo_library_rounded),
    if (owner) actionButton('Добавить публикацию', () => addText('Новая публикация', 'Подпись к фото или видео', widget.onAddGallery)),
    GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: widget.gallery.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: .95), itemBuilder: (context, index) { final item = widget.gallery[index]; final colors = [HDColors.lilac, HDColors.blue, HDColors.pink, HDColors.yellow]; return Container(decoration: BoxDecoration(color: colors[index % colors.length], borderRadius: BorderRadius.circular(19)), child: InkWell(borderRadius: BorderRadius.circular(19), onTap: () => showDialog(context: context, builder: (ctx) => AlertDialog(title: Text(item.caption), content: const Text('В этой демоверсии показана заглушка фотографии. Настоящие фото и видео появятся после подключения защищённого хранилища.'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Закрыть'))])), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.photo_rounded, size: 48, color: HDColors.accent), const SizedBox(height: 8), Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(item.caption, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, color: HDColors.ink))), Text(item.date, style: const TextStyle(fontSize: 11, color: HDColors.muted))]))); }),
    pageNote('Плановое хранение публикаций — 24 часа. Загрузка, скачивание и журнал просмотров будут подключены к облачному хранилищу.'),
  ];

  List<Widget> _financePage() => [
    PageHeading(title: parent ? 'Оплата' : 'Финансы', subtitle: 'Недельная оплата · по понедельникам', icon: Icons.account_balance_wallet_rounded),
    sectionGrid([TileInfo('Стоимость недели', money(widget.weeklyRate), Icons.payments_rounded, HDColors.blue, ''), TileInfo('Оплачено', money(widget.paid), Icons.check_circle_rounded, HDColors.green, ''), TileInfo('Остаток', money((widget.weeklyRate - widget.paid).clamp(0, double.infinity)), Icons.pending_actions_rounded, HDColors.yellow, ''), TileInfo('Статус', widget.paid >= widget.weeklyRate ? 'Оплачено' : widget.paid > 0 ? 'Частично' : 'Не оплачено', Icons.receipt_long_rounded, HDColors.lilac, '')]),
    const SizedBox(height: 15),
    if (owner) actionButton('Отметить оплату Cash / Zelle', () => showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('Отметить оплату'), content: const Text('Выберите демонстрационный способ оплаты.'), actions: [TextButton(onPressed: () { widget.onPayment(widget.weeklyRate - widget.paid); Navigator.pop(ctx); setState(() {}); }, child: const Text('Cash')), TextButton(onPressed: () { widget.onPayment(widget.weeklyRate - widget.paid); Navigator.pop(ctx); setState(() {}); }, child: const Text('Zelle'))]))),
    if (owner) actionButton('Изменить недельную ставку', () => addText('Новая ставка', 'Сумма в долларах', (v) { final amount = double.tryParse(v); if (amount != null && amount >= 0) widget.onRate(amount); })),
    pageNote('В демоверсии платежи не принимаются. Родители видят сумму и остаток; владелец отмечает Cash или Zelle. Реальные напоминания и расчёты подключаются позже.'),
  ];

  List<Widget> _staffPage() => [
    const PageHeading(title: 'Сотрудники', subtitle: 'Команда, рабочее время и расчёт оплаты', icon: Icons.people_alt_rounded),
    if (owner) actionButton('Добавить сотрудника', () => addText('Новый сотрудник', 'Имя сотрудника', widget.onAddStaff)),
    sectionGrid([TileInfo('Рабочее время', '8:30–16:00', Icons.schedule_rounded, HDColors.blue, ''), TileInfo('Расчёт', 'Почасовая / недельная оплата', Icons.payments_rounded, HDColors.green, '')]),
    const SizedBox(height: 15), const SectionHeading('Команда'),
    ...widget.staff.map((s) => infoCard(s, 'Профиль сотрудника · демонстрационные данные', Icons.person_rounded, HDColors.pink)),
    pageNote('В демоверсии отображаются тестовые профили. Реальные права доступа, рабочая история и расчёт зарплаты подключаются отдельно.'),
  ];

  List<Widget> _settingsPage() => [
    const PageHeading(title: 'Настройки', subtitle: 'Параметры профиля и приложения', icon: Icons.settings_rounded),
    infoCard('Язык приложения', 'Текущий язык: ${widget.language}', Icons.language_rounded, HDColors.blue, trailing: DropdownButton<String>(value: widget.language, items: const [DropdownMenuItem(value: 'Русский', child: Text('RU')), DropdownMenuItem(value: 'English', child: Text('EN'))], onChanged: (v) { if (v != null) { widget.onLanguage(v); setState(() {}); } })),
    infoCard('Безопасность', 'Вход по телефону и управление устройствами — серверный этап', Icons.lock_rounded, HDColors.green),
    infoCard('Уведомления', 'Push-уведомления будут доступны после подключения сервера', Icons.notifications_rounded, HDColors.yellow),
    infoCard('О приложении', 'HAPPY DAY Play & Learn · локальная демонстрация', Icons.info_outline_rounded, HDColors.lilac),
    pageNote('Переключение языка пока демонстрационное: полноценный перевод интерфейса будет подключён отдельным этапом.'),
  ];

  List<Widget> _incidentPage() => [
    const PageHeading(title: 'Инциденты', subtitle: 'События, описание и принятые меры', icon: Icons.health_and_safety_rounded),
    if (!parent) actionButton('Создать запись об инциденте', () => addText('Новый инцидент', 'Описание события и принятые меры', widget.onAddIncident)),
    sectionGrid(['Падение / удар', 'Царапина', 'Укус', 'Плохое самочувствие'].map((v) => TileInfo(v, 'Тип события', Icons.report_problem_rounded, HDColors.pink, '')).toList()),
    const SizedBox(height: 14), const SectionHeading('Записи'),
    if (widget.incidents.isEmpty) infoCard('Пока нет записей', 'Созданные инциденты появятся здесь', Icons.check_circle_outline_rounded, HDColors.green),
    ...widget.incidents.map((v) => infoCard(v, 'Запись создана в демоверсии', Icons.assignment_rounded, HDColors.pink)),
    pageNote('Реальные уведомления родителей и подтверждение ознакомления будут подключены после серверной интеграции.'),
  ];

  List<Widget> _genericPage() {
    final isTrusted = widget.title == 'Доверенные лица';
    final isArchive = widget.title == 'Архив и история';
    return [PageHeading(title: widget.title, subtitle: 'Дополнительный раздел HAPPY DAY', icon: isTrusted ? Icons.family_restroom_rounded : isArchive ? Icons.inventory_2_rounded : Icons.notifications_rounded), sectionGrid([
      TileInfo(isTrusted ? 'Представители' : isArchive ? 'Архив детей' : 'Новые уведомления', 'Демонстрационные данные', Icons.folder_open_rounded, HDColors.blue, ''),
      TileInfo(isTrusted ? 'Права доступа' : isArchive ? 'История изменений' : 'Настройки уведомлений', 'Информация раздела', Icons.manage_history_rounded, HDColors.green, ''),
    ]), infoCard('Демо-режим', 'Содержимое показано для проверки структуры будущего приложения.', Icons.info_outline_rounded, HDColors.yellow), pageNote('Для настоящего доступа, хранения и истории потребуется серверная база данных.')];
  }
}
