part of 'screens_impl.dart';

// ─── RÉCOMPENSE QUOTIDIENNE ───────────────────────────────────────
class DailyRewardScreen extends StatefulWidget {
  const DailyRewardScreen({super.key});
  @override State<DailyRewardScreen> createState() => _DailyRewardState();
}
class _DailyRewardState extends State<DailyRewardScreen> {
  static const _days = [
    {'day': 1, 'reward': '50 XP',  'icon': '⭐', 'claimed': true},
    {'day': 2, 'reward': '100 XP', 'icon': '⭐', 'claimed': true},
    {'day': 3, 'reward': '150 XP', 'icon': '🪙', 'claimed': true},
    {'day': 4, 'reward': '1 Badge','icon': '🏅', 'claimed': false, 'today': true},
    {'day': 5, 'reward': '200 XP', 'icon': '⭐', 'claimed': false},
    {'day': 6, 'reward': '250 XP', 'icon': '🪙', 'claimed': false},
    {'day': 7, 'reward': '500 XP + Badge Spécial', 'icon': '🎁', 'claimed': false},
  ];

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Récompense quotidienne'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
        // Hero
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppTheme.comorBlue.withOpacity(0.3), AppTheme.bgCard]),
          borderRadius: BorderRadius.circular(20)),
          child: Column(children: [
            const Text('📅', style: TextStyle(fontSize: 48)),
            const Text('Reviens chaque jour !', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Connecte-toi chaque jour et gagne des récompenses', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          ])),
        const SizedBox(height: 20),
        // Grid 7 days
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.0),
          itemCount: _days.length,
          itemBuilder: (_, i) {
            final d = _days[i];
            final claimed = d['claimed'] as bool;
            final isToday = d['today'] == true;
            Color borderColor = claimed ? AppTheme.comorGreen : (isToday ? AppTheme.comorYellow : AppTheme.divider);
            Color bgColor = claimed ? AppTheme.comorGreen.withOpacity(0.15) : (isToday ? AppTheme.comorYellow.withOpacity(0.1) : AppTheme.bgCard);
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(14), border: Border.all(color: borderColor, width: isToday ? 2 : 1)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Jour ${d['day']}', style: TextStyle(color: claimed ? AppTheme.comorGreen : (isToday ? AppTheme.comorYellow : AppTheme.textMuted), fontSize: 11, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(d['icon'] as String, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 4),
                Text(d['reward'] as String, style: TextStyle(color: claimed ? AppTheme.comorGreen : AppTheme.textSecondary, fontSize: 10), textAlign: TextAlign.center),
                if (claimed) const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 14),
              ]),
            );
          }),
        const SizedBox(height: 20),
        // Claim button
        BlueButton(
          label: 'Récupérer la récompense',
          onTap: () {
            context.read<GameProvider>().addResult(GameResult(score: 1, total: 1, xpGained: 100, coinsGained: 50, serie: 0, duration: Duration.zero, mode: 'daily_reward'));
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Récompense récupérée ! +100 XP'), backgroundColor: AppTheme.comorGreen));
          },
          color: AppTheme.comorGreen,
        ),
      ])),
    );
  }
}

// ─── ROUE DE LA CHANCE ────────────────────────────────────────────
class WheelScreen extends StatefulWidget {
  const WheelScreen({super.key});
  @override State<WheelScreen> createState() => _WheelState();
}
class _WheelState extends State<WheelScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;
  bool _spinning = false;
  int _attempts = 1;
  String _result = '';

  static const _prizes = ['2000 XP','Pièces 250','800 XP','Doubler','100 XP','Pièces 100','Joker','15min x2'];
  static const _colors = [0xFF3A75C4, 0xFF009A44, 0xFFFCD116, 0xFFCE1126, 0xFF9C27B0, 0xFFFF6D00, 0xFF00838F, 0xFF795548];

  @override void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
  }
  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  void _spin() {
    if (_spinning || _attempts <= 0) return;
    setState(() { _spinning = true; _result = ''; });
    _ctrl.reset();
    _ctrl.forward().then((_) {
      final idx = DateTime.now().millisecond % _prizes.length;
      setState(() { _spinning = false; _result = _prizes[idx]; _attempts--; });
      showDialog(context: context, builder: (_) => AlertDialog(
        backgroundColor: AppTheme.bgCard, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('🎉', style: TextStyle(fontSize: 48)),
          Text('Tu as gagné !', style: const TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(_result, style: const TextStyle(color: AppTheme.comorYellow, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          BlueButton(label: 'Super !', onTap: () => Navigator.pop(context)),
        ]),
      ));
    });
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Roue de la chance'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: Column(children: [
        const SizedBox(height: 20),
        const Text('Fais tourner la roue et gagne des récompenses !', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 30),
        // Wheel
        Center(child: AnimatedBuilder(
          animation: _anim,
          builder: (_, __) => Transform.rotate(
            angle: _anim.value * 8 * 3.14159,
            child: SizedBox(width: 260, height: 260, child: CustomPaint(painter: _WheelPainter(_prizes, _colors))),
          ),
        )),
        const SizedBox(height: 10),
        // Arrow indicator
        const Icon(Icons.arrow_drop_down, color: AppTheme.comorYellow, size: 36),
        const SizedBox(height: 20),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 40), child: Column(children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(20)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.refresh, color: AppTheme.comorYellow, size: 16),
              const SizedBox(width: 6),
              Text('Tu as $_attempts tentative(s)', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 13, fontWeight: FontWeight.bold)),
            ])),
          const SizedBox(height: 16),
          BlueButton(label: _spinning ? 'En cours...' : 'TOURNER', onTap: _spin, loading: _spinning, color: AppTheme.comorGreen),
        ])),
      ]),
    );
  }
}

class _WheelPainter extends CustomPainter {
  final List<String> prizes;
  final List<int> colors;
  const _WheelPainter(this.prizes, this.colors);

  @override void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final sweepAngle = 2 * 3.14159 / prizes.length;
    final paint = Paint()..style = PaintingStyle.fill;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (int i = 0; i < prizes.length; i++) {
      paint.color = Color(colors[i % colors.length]);
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), i * sweepAngle - 3.14159 / 2, sweepAngle, true, paint);

      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * sweepAngle - 3.14159 / 2 + sweepAngle / 2);
      textPainter.text = TextSpan(text: prizes[i], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold));
      textPainter.layout();
      textPainter.paint(canvas, Offset(radius * 0.5 - textPainter.width / 2, -textPainter.height / 2));
      canvas.restore();
    }

    // Border
    paint.style = PaintingStyle.stroke;
    paint.color = AppTheme.comorYellow;
    paint.strokeWidth = 3;
    canvas.drawCircle(center, radius, paint);
  }

  @override bool shouldRepaint(_) => true;
}

// ─── MESSAGERIE ───────────────────────────────────────────────────
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});
  @override State<MessagesScreen> createState() => _MessagesState();
}
class _MessagesState extends State<MessagesScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  @override void initState() { super.initState(); _tab = TabController(length: 2, vsync: this); }
  @override void dispose() { _tab.dispose(); super.dispose(); }

  static const _msgs = [
    {'name': 'Madi Assani',    'msg': 'Prêt pour notre revanche ?',      'time': '10:30', 'online': true,  'unread': 2},
    {'name': 'Ahmed Soilihi',  'msg': 'Bien joué !',                     'time': '09:13', 'online': true,  'unread': 1},
    {'name': 'Fatima Ali',     'msg': 'Tu as un excellent score !',      'time': 'Hier',  'online': false, 'unread': 0},
    {'name': 'Soule Youssouf', 'msg': 'À plus tard',                     'time': 'Hier',  'online': true,  'unread': 0},
    {'name': 'Equipe Maarifa', 'msg': 'Annonce importante !',            'time': '2 jours','online': true, 'unread': 0},
  ];

  static const _invites = [
    {'name': 'Ahmed Soilihi', 'msg': 'Madi t\'a défié en duel !', 'avatar': '1'},
    {'name': 'Fatima Ali',    'msg': 'Te challenge en Histoire',  'avatar': '6'},
  ];

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(20,16,20,0), child: Row(children: [
          const Text('Messagerie', style: TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
          const Spacer(),
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.settings_outlined, color: AppTheme.textSecondary, size: 20)),
        ])),
        const SizedBox(height: 14),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Container(
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: TabBar(controller: _tab, indicator: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(10)),
            indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent,
            tabs: const [Tab(text: 'Messages'), Tab(text: 'Invitations')],
            labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13), unselectedLabelColor: AppTheme.textMuted),
        )),
        Expanded(child: TabBarView(controller: _tab, children: [
          // Messages
          ListView.separated(padding: const EdgeInsets.all(20), itemCount: _msgs.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
            final m = _msgs[i];
            final unread = m['unread'] as int;
            return AppCard(onTap: () {}, child: Row(children: [
              Stack(children: [
                AvatarWidget(index: '$i', size: 46),
                Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: (m['online'] as bool) ? AppTheme.comorGreen : AppTheme.textMuted, shape: BoxShape.circle, border: Border.all(color: AppTheme.bgCard, width: 2)))),
              ]),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m['name'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(m['msg'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12), overflow: TextOverflow.ellipsis),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(m['time'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                if (unread > 0) ...[const SizedBox(height: 4), Container(width: 20, height: 20, decoration: const BoxDecoration(color: AppTheme.comorBlue, shape: BoxShape.circle), child: Center(child: Text('$unread', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))))],
              ]),
            ]));
          }),
          // Invitations
          ListView.separated(padding: const EdgeInsets.all(20), itemCount: _invites.length, separatorBuilder: (_, __) => const SizedBox(height: 12), itemBuilder: (_, i) {
            final inv = _invites[i];
            return AppCard(child: Row(children: [
              AvatarWidget(index: inv['avatar']!, size: 46),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(inv['name']!, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
                Text(inv['msg']!, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
              ])),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DuelLobbyScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.comorBlue, minimumSize: const Size(70, 34), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: EdgeInsets.zero),
                child: const Text('Accepter', style: TextStyle(fontSize: 11, color: Colors.white))),
            ]));
          }),
        ])),
      ])),
    );
  }
}

// ─── RECHERCHE D'AMIS ─────────────────────────────────────────────
class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});
  @override State<FriendsScreen> createState() => _FriendsState();
}
class _FriendsState extends State<FriendsScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _searchCtrl = TextEditingController();
  @override void initState() { super.initState(); _tab = TabController(length: 2, vsync: this); }
  @override void dispose() { _tab.dispose(); _searchCtrl.dispose(); super.dispose(); }

  static const _suggestions = [
    {'name': 'Ahmed Soilihi', 'level': 10, 'avatar': '1'},
    {'name': 'Fatima Ali',    'level': 8,  'avatar': '6'},
    {'name': 'Soule Youssouf','level': 14, 'avatar': '3'},
    {'name': 'Anli Mze',      'level': 6,  'avatar': '7'},
    {'name': 'Mounir Ben',    'level': 11, 'avatar': '5'},
  ];

  static const _friends = [
    {'name': 'Madi Assani',    'status': 'En ligne',    'avatar': '2', 'online': true},
    {'name': 'Ahmed Soilihi',  'status': 'En ligne',    'avatar': '1', 'online': true},
    {'name': 'Soule Youssouf', 'status': 'En ligne',    'avatar': '3', 'online': true},
    {'name': 'Fatima Ali',     'status': 'Hors ligne',  'avatar': '6', 'online': false},
    {'name': 'Anli Mze',       'status': 'Hors ligne',  'avatar': '7', 'online': false},
  ];

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(20,16,20,0), child: Row(children: [
          const AppBackButton(), const SizedBox(width: 12),
          const Text('Amis', style: TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
        ])),
        const SizedBox(height: 12),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Container(
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: TabBar(controller: _tab, indicator: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(10)),
            indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent,
            tabs: [Tab(text: 'En ligne (${_friends.where((f) => f['online'] as bool).length})'), Tab(text: 'Hors ligne (${_friends.where((f) => !(f['online'] as bool)).length})')],
            labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12), unselectedLabelColor: AppTheme.textMuted),
        )),
        // Search
        Padding(padding: const EdgeInsets.fromLTRB(20,12,20,0), child: Container(
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: TextField(controller: _searchCtrl, style: const TextStyle(color: AppTheme.textPrimary),
            decoration: const InputDecoration(hintText: 'Rechercher un joueur...', hintStyle: TextStyle(color: AppTheme.textMuted), prefixIcon: Icon(Icons.search, color: AppTheme.textMuted, size: 20), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
        )),
        Expanded(child: TabBarView(controller: _tab, children: [
          _FriendList(friends: _friends.where((f) => f['online'] as bool).toList()),
          _FriendList(friends: _friends.where((f) => !(f['online'] as bool)).toList()),
        ])),
        // Add by code
        Padding(padding: const EdgeInsets.all(16), child: Row(children: [
          Expanded(child: Container(height: 44, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
            child: const TextField(decoration: InputDecoration(hintText: 'Entrer le code du joueur', hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 12), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12))))),
          const SizedBox(width: 10),
          Container(width: 44, height: 44, decoration: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.qr_code, color: Colors.white, size: 22)),
        ])),
        Padding(padding: const EdgeInsets.fromLTRB(16,0,16,16), child: OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.person_add, size: 16),
          label: const Text('Inviter des amis'),
          style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 44), side: const BorderSide(color: AppTheme.divider), foregroundColor: AppTheme.textSecondary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        )),
      ])),
    );
  }
}

class _FriendList extends StatelessWidget {
  final List<Map<String, dynamic>> friends;
  const _FriendList({required this.friends});
  @override Widget build(BuildContext context) => ListView.separated(
    padding: const EdgeInsets.all(16), itemCount: friends.length, separatorBuilder: (_, __) => const SizedBox(height: 10),
    itemBuilder: (_, i) {
      final f = friends[i]; final online = f['online'] as bool;
      return AppCard(child: Row(children: [
        Stack(children: [
          AvatarWidget(index: f['avatar'] as String, size: 44),
          Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: online ? AppTheme.comorGreen : AppTheme.textMuted, shape: BoxShape.circle, border: Border.all(color: AppTheme.bgCard, width: 2)))),
        ]),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(f['name'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
          Text(f['status'] as String, style: TextStyle(color: online ? AppTheme.comorGreen : AppTheme.textMuted, fontSize: 12)),
        ])),
        IconButton(icon: const Icon(Icons.message_outlined, color: AppTheme.textMuted, size: 20), onPressed: () {}),
        if (online) ElevatedButton(onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.comorBlue, minimumSize: const Size(60, 32), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), padding: EdgeInsets.zero),
          child: const Text('Défier', style: TextStyle(fontSize: 11, color: Colors.white))),
      ]));
    });
}

// ─── RÉCOMPENSES SAISONNIÈRES ─────────────────────────────────────
class SeasonalRewardsScreen extends StatelessWidget {
  const SeasonalRewardsScreen({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Récompenses saisonnières'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
        // Season card
        Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppTheme.comorBlue.withOpacity(0.4), AppTheme.comorGreen.withOpacity(0.3)]),
          borderRadius: BorderRadius.circular(22)),
          child: Column(children: [
            const Text('🏆', style: TextStyle(fontSize: 52)),
            const Text('Saison 1', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            const Text('Grand Comore', style: TextStyle(color: AppTheme.textPrimary, fontSize: 24, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(20)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.timer_outlined, color: AppTheme.comorYellow, size: 14), SizedBox(width: 5), Text('Fin de la saison : 25j 12h', style: TextStyle(color: AppTheme.comorYellow, fontSize: 12, fontWeight: FontWeight.bold))])),
          ])),
        const SizedBox(height: 20),
        // Level progress
        AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [const Text('Ton niveau', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)), const Spacer(), const Text('Or', style: TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 10),
          XpBar(xp: 2450, xpMax: 5000, height: 12),
          const SizedBox(height: 6),
          const Text('2 450 / 5 000 XP', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ])),
        const SizedBox(height: 16),
        const SectionTitle(title: 'Récompenses du niveau Or'),
        const SizedBox(height: 14),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _SeasonReward(icon: '⭐', label: '1 000 XP'),
          _SeasonReward(icon: '🪙', label: '500'),
          _SeasonReward(icon: '🏅', label: 'Badge Or'),
          _SeasonReward(icon: '🎭', label: 'Avatar exclusif'),
        ]),
        const SizedBox(height: 20),
        OutlinedButton(onPressed: () {},
          style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 46), side: const BorderSide(color: AppTheme.comorBlue), foregroundColor: AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Voir le classement saisonnier')),
      ])),
    );
  }
}
class _SeasonReward extends StatelessWidget {
  final String icon, label;
  const _SeasonReward({required this.icon, required this.label});
  @override Widget build(BuildContext context) => Column(children: [
    Container(width: 52, height: 52, decoration: BoxDecoration(color: AppTheme.comorYellow.withOpacity(0.15), shape: BoxShape.circle, border: Border.all(color: AppTheme.comorYellow.withOpacity(0.4))), child: Center(child: Text(icon, style: const TextStyle(fontSize: 24)))),
    const SizedBox(height: 6),
    Text(label, style: const TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold, fontSize: 12)),
  ]);
}

// ─── HALL DES CHAMPIONS ───────────────────────────────────────────
class HallOfFameScreen extends StatelessWidget {
  const HallOfFameScreen({super.key});
  @override Widget build(BuildContext context) {
    final entries = QuizData.leaderboard;
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Hall des champions'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: Column(children: [
        // Top 3
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: LinearGradient(colors: [AppTheme.comorYellow.withOpacity(0.15), AppTheme.bgPrimary], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: Column(children: [
            const Text('Top 100 de tous les temps', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            const SizedBox(height: 16),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(child: _HofCard(e: entries[1], h: 110, medal: '🥈')),
              const SizedBox(width: 8),
              Expanded(child: _HofCard(e: entries[0], h: 140, medal: '🥇')),
              const SizedBox(width: 8),
              Expanded(child: _HofCard(e: entries[2], h: 90, medal: '🥉')),
            ]),
          ])),
        // List
        Expanded(child: ListView.separated(padding: const EdgeInsets.all(16), itemCount: entries.length - 3, separatorBuilder: (_, __) => const SizedBox(height: 8), itemBuilder: (_, i) {
          final e = entries[i + 3];
          return Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: e.isCurrentUser ? AppTheme.comorBlue.withOpacity(0.1) : AppTheme.bgCard, borderRadius: BorderRadius.circular(12), border: e.isCurrentUser ? Border.all(color: AppTheme.comorBlue.withOpacity(0.4)) : null),
            child: Row(children: [
              SizedBox(width: 28, child: Text('${e.rank}', style: const TextStyle(color: AppTheme.textMuted, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
              const SizedBox(width: 10),
              AvatarWidget(index: e.avatarIndex, size: 36),
              const SizedBox(width: 10),
              Expanded(child: Text(e.username, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold))),
              XpChip(amount: e.xp),
            ]));
        })),
        Padding(padding: const EdgeInsets.all(16), child: OutlinedButton(onPressed: () {},
          style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 46), side: const BorderSide(color: AppTheme.comorGreen), foregroundColor: AppTheme.comorGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Voir le classement complet'))),
      ]),
    );
  }
}
class _HofCard extends StatelessWidget {
  final LeaderboardEntry e; final double h; final String medal;
  const _HofCard({required this.e, required this.h, required this.medal});
  @override Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
    Text(medal, style: const TextStyle(fontSize: 22)),
    AvatarWidget(index: e.avatarIndex, size: 42, showBorder: true),
    const SizedBox(height: 4),
    Text(e.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
    Text('${e.xp} XP', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 10)),
    const SizedBox(height: 4),
    Container(height: h, decoration: BoxDecoration(color: AppTheme.comorBlue.withOpacity(0.15), borderRadius: const BorderRadius.vertical(top: Radius.circular(10)), border: Border.all(color: AppTheme.comorBlue.withOpacity(0.4))),
      child: Center(child: Text('${e.rank}', style: const TextStyle(color: AppTheme.comorBlue, fontSize: 22, fontWeight: FontWeight.w900)))),
  ]);
}
