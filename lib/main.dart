import 'package:flutter/material.dart';

void main() => runApp(const HappyDayApp());

class Palette {
  static const cream = Color(0xFFFFFBF3);
  static const ink = Color(0xFF394B59);
  static const muted = Color(0xFF71818A);
  static const blue = Color(0xFFE4F3FB);
  static const yellow = Color(0xFFFFF0C9);
  static const green = Color(0xFFE5F3E5);
  static const pink = Color(0xFFFCE8EE);
  static const purple = Color(0xFFEDE8FA);
  static const accent = Color(0xFF438EAD);
  static const orange = Color(0xFFF3B56C);
}

enum AppRole { owner, teacher, parent }

class DemoChild {
  DemoChild(this.name, this.age, this.group, {this.present = true, this.note = 'Хорошее настроение'});
  String name;
  String age;
  String group;
  bool present;
  String note;
}

class DemoMessage {
  DemoMessage(this.text, this.from, this.time);
  String text;
  bool from;
  String time;
}

class HappyDayApp extends StatelessWidget {
  const HappyDayApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'HAPPY DAY Play & Learn',
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Palette.cream,
      colorScheme: ColorScheme.fromSeed(seedColor: Palette.accent),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(backgroundColor: Palette.cream, foregroundColor: Palette.ink, elevation: 0),
    ),
    home: const MainScreen(),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  AppRole role = AppRole.parent;
  int tab = 0;
  final List<DemoChild> children = [
    DemoChild('Миша', '4 года', 'Младшая группа'),
    DemoChild('София', '3 года', 'Младшая группа', present: false, note: 'Сегодня отсутствует'),
    DemoChild('Артём', '4 года', 'Старшая группа'),
    DemoChild('Эмма', '2 года', 'Младшая группа'),
  ];
  final List<DemoMessage> messages = [
    DemoMessage('Доброе утро! Сегодня у детей творческое занятие 🌈', false, '09:10'),
    DemoMessage('Спасибо! Миша будет рад 😊', true, '09:24'),
  ];
  final List<String> diary = ['Приход · 8:42', 'Завтрак · хорошо поел', 'Игры и развивающее занятие', 'Прогулка на свежем воздухе'];
  final List<String> gallery = ['Весёлое утро в HAPPY DAY', 'Творческое занятие', 'Прогулка'];
  final List<String> events = ['Новогодний праздник · 30 декабря', 'Зимняя фотосессия · 5 января', 'День открытых дверей · 12 января'];
  final List<String> menu = ['Завтрак: овсяная каша, банан', 'Обед: суп, курица с рисом', 'Полдник: йогурт и фрукты'];
  double weeklyRate = 185;
  double paid = 185;
  String selectedLanguage = 'Русский';

  bool get isOwner => role == AppRole.owner;
  bool get isTeacher => role == AppRole.teacher;
  bool get isParent => role == AppRole.parent;
  String get roleName => isOwner ? 'Дороти · Администратор' : isTeacher ? 'Воспитатель' : 'Родитель';

  void openModule(String name) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ModulePage(
      title: name,
      role: role,
      children: children,
      diary: diary,
      messages: messages,
      gallery: gallery,
      events: events,
      menu: menu,
      weeklyRate: weeklyRate,
      paid: paid,
      onChanged: () => setState(() {}),
      onAddDiary: (v) => setState(() => diary.add(v)),
      onAddEvent: (v) => setState(() => events.add(v)),
      onAddGallery: (v) => setState(() => gallery.add(v)),
      onAddMenu: (v) => setState(() => menu.add(v)),
      onAddMessage: (v) => setState(() => messages.add(DemoMessage(v, true, TimeOfDay.now().format(context)))),
      onPayment: (v) => setState(() => paid = (paid + v).clamp(0, weeklyRate).toDouble()),
      onRate: (v) => setState(() => weeklyRate = v),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final destinations = const [
      NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Главная'),
      NavigationDestination(icon: Icon(Icons.child_care_rounded), label: 'Дети'),
      NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Дневник'),
      NavigationDestination(icon: Icon(Icons.chat_bubble_rounded), label: 'Чаты'),
      NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Ещё'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [Text('🌈 ', style: TextStyle(fontSize: 23)), Text('HAPPY DAY', style: TextStyle(color: Palette.accent, fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 18))]),
        actions: [
          IconButton(onPressed: () => openModule('Уведомления'), icon: const Icon(Icons.notifications_none_rounded, color: Palette.accent)),
          PopupMenuButton<AppRole>(
            tooltip: 'Сменить роль', icon: const Icon(Icons.account_circle_rounded, color: Palette.accent, size: 29),
            onSelected: (v) => setState(() { role = v; tab = 0; }),
            itemBuilder: (_) => const [
              PopupMenuItem(value: AppRole.owner, child: Text('Дороти — Администратор')),
              PopupMenuItem(value: AppRole.teacher, child: Text('Воспитатель')),
              PopupMenuItem(value: AppRole.parent, child: Text('Родитель')),
            ],
          ), const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(child: IndexedStack(index: tab, children: [
        _home(), _childrenTab(), _diaryTab(), _chatsTab(), _moreTab(),
      ])),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFDCEEF6), indicatorColor: Palette.yellow, selectedIndex: tab, height: 68,
        onDestinationSelected: (v) => setState(() => tab = v), destinations: destinations,
      ),
    );
  }

  Widget _home() {
    if (isParent) {
      return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
        _brand(), _welcome('Добро пожаловать!', 'Всё самое важное о дне Миши — в одном месте.'),
        _wideCard('Мой ребёнок', 'Миша · В садике', Icons.child_friendly_rounded, Palette.blue, () => openModule('Карточка ребёнка')),
        _wideCard('Сегодня в садике', 'Завтрак · Игры · Прогулка · Обед · Тихий час', Icons.wb_sunny_rounded, Palette.yellow, () => openModule('Дневник')),
        _wideCard('Ближайшие события', events.take(2).join('\n'), Icons.calendar_month_rounded, Palette.green, () => openModule('Календарь')),
        _wideCard('Оплата', 'Баланс недели: ${_money(weeklyRate - paid)} к оплате', Icons.account_balance_wallet_rounded, Palette.purple, () => openModule('Оплата')),
        _wideCard('Сообщения', '${messages.length} сообщения в чате с садом', Icons.mail_rounded, Palette.pink, () => openModule('Сообщения')),
        _wideCard('Фото и видео', 'Моменты из жизни HAPPY DAY', Icons.photo_library_rounded, Palette.purple, () => openModule('Фото и видео')),
      ]);
    }
    if (isTeacher) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        _brand(), _welcome('Здравствуйте!', 'Ваши дети, занятия и ежедневные записи.'),
        _grid([
          _TileData('Моя группа', Icons.groups_rounded, Palette.blue, 'Дети'),
          _TileData('Посещаемость', Icons.fact_check_rounded, Palette.yellow, 'Посещаемость'),
          _TileData('Дневник группы', Icons.menu_book_rounded, Palette.green, 'Дневник'),
          _TileData('Меню', Icons.restaurant_menu_rounded, Palette.pink, 'Меню'),
          _TileData('Инциденты', Icons.health_and_safety_rounded, Palette.purple, 'Инциденты'),
          _TileData('Календарь', Icons.calendar_month_rounded, Palette.blue, 'Календарь'),
        ]),
      ]);
    }
    return ListView(padding: const EdgeInsets.all(16), children: [
      _brand(), _welcome('Панель управления', 'Добро пожаловать в управление HAPPY DAY.'),
      _grid([
        _TileData('Дети', Icons.child_care_rounded, Palette.blue, 'Дети'),
        _TileData('Сотрудники', Icons.people_alt_rounded, Palette.yellow, 'Сотрудники'),
        _TileData('Посещаемость', Icons.fact_check_rounded, Palette.green, 'Посещаемость'),
        _TileData('Финансы', Icons.account_balance_wallet_rounded, Palette.purple, 'Финансы'),
        _TileData('Дневник', Icons.menu_book_rounded, Palette.pink, 'Дневник'),
        _TileData('Сообщения', Icons.chat_rounded, Palette.blue, 'Сообщения'),
        _TileData('Меню', Icons.restaurant_menu_rounded, Palette.yellow, 'Меню'),
        _TileData('Календарь', Icons.calendar_month_rounded, Palette.green, 'Календарь'),
        _TileData('Фото и видео', Icons.photo_library_rounded, Palette.purple, 'Фото и видео'),
        _TileData('Архив и история', Icons.inventory_2_rounded, Palette.pink, 'Архив и история'),
        _TileData('Настройки', Icons.settings_rounded, Palette.blue, 'Настройки'),
        _TileData('Инциденты', Icons.health_and_safety_rounded, Palette.yellow, 'Инциденты'),
      ]),
    ]);
  }

  Widget _brand() => const Padding(padding: EdgeInsets.only(top: 4, bottom: 16), child: Column(children: [Text('☀️ 🌈', style: TextStyle(fontSize: 27)), Text('HAPPY DAY', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Palette.accent, letterSpacing: 1.2)), Text('Play & Learn', style: TextStyle(color: Color(0xFFB87937), fontWeight: FontWeight.bold, fontSize: 15))]));
  Widget _welcome(String title, String subtitle) => Padding(padding: const EdgeInsets.only(bottom: 14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Palette.ink)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: Palette.muted))]));
  Widget _wideCard(String title, String subtitle, IconData icon, Color color, VoidCallback tap) => Card(color: color, elevation: 0, margin: const EdgeInsets.only(bottom: 11), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)), child: InkWell(borderRadius: BorderRadius.circular(19), onTap: tap, child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [Icon(icon, size: 30, color: Palette.accent), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Palette.ink)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: Palette.ink, fontSize: 13))])), const Icon(Icons.chevron_right_rounded, color: Palette.accent)]))));
  Widget _grid(List<_TileData> items) => GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, mainAxisSpacing: 11, crossAxisSpacing: 11, childAspectRatio: 1.34, children: items.map((e) => InkWell(borderRadius: BorderRadius.circular(20), onTap: () => openModule(e.route), child: Container(decoration: BoxDecoration(color: e.color, borderRadius: BorderRadius.circular(20)), padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(e.icon, color: Palette.accent, size: 30), Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Palette.ink, fontSize: 15)), const Align(alignment: Alignment.bottomRight, child: Icon(Icons.arrow_forward_rounded, color: Palette.accent, size: 18))])))).toList());

  Widget _childrenTab() => _simpleList('Дети', 'Карточки детей и информация о группе.', Icons.child_care_rounded, children.map((c) => _wideCard(c.name, '${c.age} · ${c.group} · ${c.present ? 'В садике' : 'Не пришёл'}', Icons.face_rounded, Palette.blue, () => openModule('Карточка: ${c.name}'))).toList(), isOwner ? () => _addText('Добавить ребёнка', 'Имя ребёнка', (v) => setState(() => children.add(DemoChild(v, '3 года', 'Новая группа')))) : null);
  Widget _diaryTab() => _simpleList('Дневник', 'События сегодняшнего дня.', Icons.menu_book_rounded, diary.map((v) => _wideCard(v.split('·').first.trim(), v, Icons.event_note_rounded, Palette.green, () => openModule('Дневник'))).toList(), isParent ? null : () => _addText('Новая запись', 'Что произошло?', (v) => setState(() => diary.add(v))));
  Widget _chatsTab() => _simpleList('Сообщения', 'Личный чат с детским садом.', Icons.chat_rounded, [ _wideCard('Детский сад HAPPY DAY', '${messages.length} сообщений · последнее ${messages.last.time}', Icons.home_rounded, Palette.blue, () => openModule('Сообщения')), if (isOwner) _wideCard('Массовое сообщение', 'Отправка нескольким родителям в личные чаты', Icons.campaign_rounded, Palette.yellow, () => openModule('Массовые сообщения')) ], null);
  Widget _moreTab() {
    final items = <_TileData>[
      _TileData('Календарь', Icons.calendar_month_rounded, Palette.blue, 'Календарь'),
      _TileData('Меню', Icons.restaurant_menu_rounded, Palette.yellow, 'Меню'),
      _TileData('Посещаемость', Icons.fact_check_rounded, Palette.green, 'Посещаемость'),
      _TileData('Фото и видео', Icons.photo_library_rounded, Palette.purple, 'Фото и видео'),
      _TileData('Профиль', Icons.person_rounded, Palette.pink, 'Профиль'),
    ];
    if (isOwner) items.addAll([_TileData('Финансы', Icons.account_balance_wallet_rounded, Palette.purple, 'Финансы'), _TileData('Сотрудники', Icons.people_alt_rounded, Palette.yellow, 'Сотрудники'), _TileData('Архив и история', Icons.inventory_2_rounded, Palette.green, 'Архив и история'), _TileData('Настройки сада', Icons.settings_rounded, Palette.blue, 'Настройки сада'), _TileData('Инциденты', Icons.health_and_safety_rounded, Palette.pink, 'Инциденты')]);
    if (isTeacher) items.addAll([_TileData('Инциденты', Icons.health_and_safety_rounded, Palette.pink, 'Инциденты'), _TileData('Моя группа', Icons.groups_rounded, Palette.green, 'Моя группа')]);
    if (isParent) items.addAll([_TileData('Доверенные лица', Icons.family_restroom_rounded, Palette.green, 'Доверенные лица'), _TileData('Заявки', Icons.assignment_turned_in_rounded, Palette.yellow, 'Заявки'), _TileData('Оплата', Icons.account_balance_wallet_rounded, Palette.purple, 'Оплата')]);
    return ListView(padding: const EdgeInsets.all(16), children: [_welcome('Дополнительные разделы', 'Роль: $roleName'), _grid(items)]);
  }
  Widget _simpleList(String title, String subtitle, IconData icon, List<Widget> cards, VoidCallback? add) => ListView(padding: const EdgeInsets.all(16), children: [_PageTitle(title, subtitle, icon), if (add != null) Padding(padding: const EdgeInsets.only(bottom: 12), child: FilledButton.icon(onPressed: add, icon: const Icon(Icons.add), label: const Text('Добавить'))), ...cards]);
  void _addText(String title, String hint, ValueChanged<String> save) => showDialog(context: context, builder: (ctx) { final controller = TextEditingController(); return AlertDialog(backgroundColor: Palette.cream, title: Text(title), content: TextField(controller: controller, autofocus: true, decoration: InputDecoration(hintText: hint)), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')), FilledButton(onPressed: () { if (controller.text.trim().isNotEmpty) save(controller.text.trim()); Navigator.pop(ctx); }, child: const Text('Сохранить'))]); });
  String _money(double v) => '\$${v.toStringAsFixed(2)}';
}

class _TileData { final String title; final IconData icon; final Color color; final String route; const _TileData(this.title, this.icon, this.color, this.route); }

class _PageTitle extends StatelessWidget {
  final String title, subtitle; final IconData icon;
  const _PageTitle(this.title, this.subtitle, this.icon);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 18), child: Row(children: [Container(width: 49, height: 49, decoration: BoxDecoration(color: Palette.blue, borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: Palette.accent, size: 27)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Palette.ink)), Text(subtitle, style: const TextStyle(color: Palette.muted, fontSize: 13))]))]));
}

class ModulePage extends StatefulWidget {
  final String title; final AppRole role; final List<DemoChild> children; final List<String> diary, gallery, events, menu; final List<DemoMessage> messages; final double weeklyRate, paid;
  final VoidCallback onChanged; final ValueChanged<String> onAddDiary, onAddEvent, onAddGallery, onAddMenu, onAddMessage; final ValueChanged<double> onPayment, onRate;
  const ModulePage({super.key, required this.title, required this.role, required this.children, required this.diary, required this.gallery, required this.events, required this.menu, required this.messages, required this.weeklyRate, required this.paid, required this.onChanged, required this.onAddDiary, required this.onAddEvent, required this.onAddGallery, required this.onAddMenu, required this.onAddMessage, required this.onPayment, required this.onRate});
  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  final TextEditingController _message = TextEditingController();
  bool get owner => widget.role == AppRole.owner;
  bool get parent => widget.role == AppRole.parent;
  @override
  void dispose() { _message.dispose(); super.dispose(); }
  void _add(String title, String hint, ValueChanged<String> save) { final c = TextEditingController(); showDialog(context: context, builder: (ctx) => AlertDialog(backgroundColor: Palette.cream, title: Text(title), content: TextField(controller: c, autofocus: true, decoration: InputDecoration(hintText: hint)), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')), FilledButton(onPressed: () { if (c.text.trim().isNotEmpty) save(c.text.trim()); Navigator.pop(ctx); setState(() {}); }, child: const Text('Сохранить'))])); }
  Widget _card(String title, String text, IconData icon, Color color, {Widget? trailing, VoidCallback? onTap}) => Card(color: color, elevation: 0, margin: const EdgeInsets.only(bottom: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)), child: ListTile(onTap: onTap, contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5), leading: Icon(icon, color: Palette.accent, size: 27), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Palette.ink)), subtitle: Text(text, style: const TextStyle(color: Palette.ink)), trailing: trailing));
  Widget _addButton(String label, VoidCallback action) => Padding(padding: const EdgeInsets.only(bottom: 12), child: FilledButton.icon(onPressed: action, icon: const Icon(Icons.add_rounded), label: Text(label)));
  @override
  Widget build(BuildContext context) {
    final title = widget.title;
    return Scaffold(backgroundColor: Palette.cream, appBar: AppBar(title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), backgroundColor: Palette.cream), body: ListView(padding: const EdgeInsets.all(16), children: [
      const Center(child: Text('🌈 HAPPY DAY  ·  Play & Learn', style: TextStyle(color: Palette.accent, fontWeight: FontWeight.w900, letterSpacing: .5))), const SizedBox(height: 16),
      if (title == 'Дети' || title == 'Моя группа' || title.startsWith('Карточка')) ..._children(),
      if (title == 'Посещаемость') ..._attendance(),
      if (title == 'Дневник') ..._diary(),
      if (title == 'Меню') ..._menu(),
      if (title == 'Календарь' || title == 'Заявки') ..._calendar(),
      if (title == 'Сообщения' || title == 'Массовые сообщения') ..._chat(),
      if (title == 'Фото и видео') ..._gallery(),
      if (title == 'Оплата' || title == 'Финансы') ..._finance(),
      if (title == 'Сотрудники') ..._staff(),
      if (title == 'Настройки' || title == 'Настройки сада' || title == 'Профиль') ..._settings(),
      if (title == 'Инциденты') ..._incidents(),
      if (title == 'Архив и история' || title == 'Уведомления' || title == 'Доверенные лица') ..._generic(),
    ]));
  }
  List<Widget> _children() => [
    _PageTitle(widget.title, 'Тестовые карточки детей · демонстрационные данные', Icons.child_care_rounded),
    if (owner) _addButton('Добавить ребёнка', () => _add('Новый ребёнок', 'Имя ребёнка', (v) { widget.children.add(DemoChild(v, '3 года', 'Новая группа')); widget.onChanged(); })),
    ...widget.children.where((c) => !parent || c.name == 'Миша').map((c) => _card(c.name, '${c.age} · ${c.group} · ${c.present ? 'В садике' : 'Не пришёл'}', Icons.face_rounded, Palette.blue, trailing: const Icon(Icons.chevron_right), onTap: () => showDialog(context: context, builder: (ctx) => AlertDialog(title: Text(c.name), content: Text('Возраст: ${c.age}\nГруппа: ${c.group}\nСтатус: ${c.present ? 'В садике' : 'Не пришёл'}\nЗаметка: ${c.note}'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Закрыть'))])))),
    if (parent) _card('Профиль ребёнка', 'Дата рождения · контакты родителей · важная информация', Icons.badge_rounded, Palette.yellow),
  ];
  List<Widget> _attendance() => [
    const _PageTitle('Посещаемость', 'Отметки прихода и ухода · сегодня', Icons.fact_check_rounded),
    ...widget.children.where((c) => owner || c.name == 'Миша' || !parent).map((c) => _card(c.name, c.present ? 'В садике' : 'Не пришёл', Icons.child_care_rounded, c.present ? Palette.green : Palette.pink, trailing: owner || !parent ? Switch(value: c.present, onChanged: (v) { setState(() => c.present = v); widget.onChanged(); }) : null)),
    const Text('Статусы демонстрационные. В реальном приложении время прихода и ухода будет фиксироваться автоматически.', style: TextStyle(color: Palette.muted)),
  ];
  List<Widget> _diary() => [
    _PageTitle('Дневник за сегодня', parent ? 'События дня вашего ребёнка' : 'Добавляйте события по мере дня', Icons.menu_book_rounded),
    if (!parent) _addButton('Добавить запись', () => _add('Новая запись дневника', 'Например: Полдник — съел всё', widget.onAddDiary)),
    ...widget.diary.map((v) => _card(v, 'Запись за сегодня', Icons.event_note_rounded, Palette.green)),
    _card('Сон', 'Начало · окончание · общая продолжительность', Icons.bedtime_rounded, Palette.purple),
    _card('Питание', 'Завтрак · обед · полдник', Icons.restaurant_rounded, Palette.yellow),
  ];
  List<Widget> _menu() => [
    _PageTitle('Меню', 'Питание в детском саду', Icons.restaurant_menu_rounded),
    if (owner) _addButton('Добавить блюдо / приём пищи', () => _add('Добавить в меню', 'Название приёма пищи и блюда', widget.onAddMenu)),
    ...widget.menu.map((v) => _card(v, 'Меню на следующий день', Icons.restaurant_rounded, Palette.yellow)),
  ];
  List<Widget> _calendar() => [
    _PageTitle('Календарь', 'Декабрь 2026 · январь 2027', Icons.calendar_month_rounded),
    _card('Понедельник', 'Календарная неделя начинается с понедельника', Icons.calendar_today_rounded, Palette.blue),
    if (owner) _addButton('Добавить событие / закрытый день', () => _add('Новое событие', 'Название и дата события', widget.onAddEvent)),
    ...widget.events.map((v) => _card(v, parent ? 'Событие детского сада' : 'Событие · нажмите для подробностей', Icons.event_rounded, Palette.green, trailing: parent ? TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Заявка отправлена (демо)'))), child: const Text('Участвуем')) : null)),
    if (parent) _addButton('Запросить дополнительный день', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Запрос отправлен Дороти (демо)')))),
  ];
  List<Widget> _chat() => [
    _PageTitle('Детский сад HAPPY DAY', 'Личная переписка с семьёй', Icons.chat_rounded),
    ...widget.messages.map((m) => Align(alignment: m.from ? Alignment.centerRight : Alignment.centerLeft, child: Container(margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(13), constraints: const BoxConstraints(maxWidth: 290), decoration: BoxDecoration(color: m.from ? Palette.blue : Palette.green, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Align(alignment: Alignment.centerLeft, child: Text(m.text, style: const TextStyle(color: Palette.ink))), const SizedBox(height: 4), Text(m.time, style: const TextStyle(color: Palette.muted, fontSize: 11))])))),
    const SizedBox(height: 8),
    if (owner || parent) Row(children: [Expanded(child: TextField(controller: _message, decoration: InputDecoration(hintText: 'Написать сообщение…', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), IconButton(onPressed: () { if (_message.text.trim().isNotEmpty) { widget.onAddMessage(_message.text.trim()); _message.clear(); setState(() {}); } }, icon: const Icon(Icons.send_rounded, color: Palette.accent))]),
    const SizedBox(height: 8), const Text('В демонстрации сообщения хранятся только в памяти приложения. Вложения и push-уведомления подключаются позже.', style: TextStyle(color: Palette.muted, fontSize: 12)),
    if (owner && widget.title == 'Массовые сообщения') _card('Массовая отправка', 'Выбор родителей и подтверждение списка получателей будет подключён к серверной версии.', Icons.campaign_rounded, Palette.yellow),
  ];
  List<Widget> _gallery() => [
    _PageTitle('Фото и видео', 'Публикации детского сада · тестовая галерея', Icons.photo_library_rounded),
    if (owner) _addButton('Добавить публикацию', () => _add('Новая публикация', 'Подпись к фото или видео', widget.onAddGallery)),
    ...widget.gallery.map((v) => Container(height: 150, margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: Palette.purple, borderRadius: BorderRadius.circular(20)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.photo_rounded, size: 43, color: Palette.accent), const SizedBox(height: 9), Text(v, style: const TextStyle(fontWeight: FontWeight.bold, color: Palette.ink)), const Text('Фото/видео появится после подключения хранилища', style: TextStyle(fontSize: 11, color: Palette.muted))]))),
    const Text('Плановое хранение публикаций: 24 часа. В этой версии изображения-заглушки, загрузка и скачивание ещё не подключены.', style: TextStyle(color: Palette.muted, fontSize: 12)),
  ];
  List<Widget> _finance() => [
    _PageTitle(parent ? 'Оплата' : 'Финансы', 'Недельная оплата · понедельник', Icons.account_balance_wallet_rounded),
    _card('Стоимость недели', '\$${widget.weeklyRate.toStringAsFixed(2)}', Icons.payments_rounded, Palette.blue),
    _card('Оплачено', '\$${widget.paid.toStringAsFixed(2)}', Icons.check_circle_rounded, Palette.green),
    _card('Остаток', '\$${(widget.weeklyRate - widget.paid).toStringAsFixed(2)}', Icons.pending_actions_rounded, Palette.yellow),
    if (owner) _addButton('Отметить оплату Cash / Zelle', () => showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('Отметить оплату'), content: const Text('Выберите способ оплаты'), actions: [TextButton(onPressed: () { widget.onPayment(widget.weeklyRate - widget.paid); Navigator.pop(ctx); setState(() {}); }, child: const Text('Cash')), TextButton(onPressed: () { widget.onPayment(widget.weeklyRate - widget.paid); Navigator.pop(ctx); setState(() {}); }, child: const Text('Zelle'))]))),
    if (owner) _addButton('Изменить недельную ставку', () => _add('Новая ставка', 'Сумма в долларах', (v) { final n = double.tryParse(v); if (n != null && n >= 0) widget.onRate(n); })),
    const Text('Демонстрационный расчёт. Реальные платежи не принимаются, данные не сохраняются на сервере.', style: TextStyle(color: Palette.muted, fontSize: 12)),
  ];
  List<Widget> _staff() => [
    const _PageTitle('Сотрудники', 'Профили, рабочее время и расчёт оплаты', Icons.people_alt_rounded),
    _card('Алина · Владелица', 'Администратор · полный доступ', Icons.person_rounded, Palette.pink),
    _card('Воспитатель 1', 'Рабочее время · 8:30–16:00', Icons.person_rounded, Palette.blue),
    _card('История работы', 'Часы и недельный расчёт оплаты', Icons.schedule_rounded, Palette.green),
    if (owner) _addButton('Добавить сотрудника', () => _add('Новый сотрудник', 'Имя сотрудника', (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$v добавлен(а) в демо'))))),
  ];
  List<Widget> _settings() => [
    const _PageTitle('Настройки', 'Демонстрационные параметры приложения', Icons.settings_rounded),
    _card('Язык приложения', 'Русский / English', Icons.language_rounded, Palette.blue, trailing: DropdownButton<String>(value: 'Русский', items: const [DropdownMenuItem(value: 'Русский', child: Text('RU')), DropdownMenuItem(value: 'English', child: Text('EN'))], onChanged: (v) { if (v != null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Выбран язык: $v (демо)'))); })),
    _card('Безопасность', 'В реальной версии: вход по телефону и управление устройствами', Icons.lock_rounded, Palette.green),
    _card('Уведомления', 'Настройки push-уведомлений будут доступны после подключения сервера', Icons.notifications_rounded, Palette.yellow),
    _card('О приложении', 'HAPPY DAY Play & Learn · локальная демонстрация', Icons.info_outline_rounded, Palette.purple),
  ];
  List<Widget> _incidents() => [
    const _PageTitle('Инциденты', 'Записи о событиях и уведомление родителей', Icons.health_and_safety_rounded),
    ...['Падение / удар', 'Царапина', 'Укус', 'Плохое самочувствие', 'Другое'].map((v) => _card(v, 'Добавьте описание, принятые меры и при необходимости фото', Icons.report_problem_rounded, Palette.pink)),
    if (!parent) _addButton('Создать запись об инциденте', () => _add('Новый инцидент', 'Краткое описание события', (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Инцидент записан в демо: $v'))))),
  ];
  List<Widget> _generic() => [
    _PageTitle(widget.title, 'Раздел демонстрационной версии', Icons.folder_open_rounded),
    _card('История и действия', 'Здесь будут отображаться записи и изменения.', Icons.history_rounded, Palette.blue),
    _card('Демонстрационные данные', 'Содержимое не является реальными данными детей и семей.', Icons.info_outline_rounded, Palette.yellow),
    if (widget.title == 'Доверенные лица') _card('Представитель ребёнка', 'Тестовая запись · доступ только к галерее', Icons.family_restroom_rounded, Palette.green),
  ];
}
