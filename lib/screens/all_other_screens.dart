part of 'screens_impl.dart';

// ─── DUEL LOBBY ───────────────────────────────────────────────────
class DuelLobbyScreen extends StatefulWidget {
  const DuelLobbyScreen({super.key});
  @override State<DuelLobbyScreen> createState() => _DuelLobbyState();
}
class _DuelLobbyState extends State<DuelLobbyScreen> {
  bool _searching = false;
  final _opponents = [
    DuelPlayer(id:'1', username:'Ahmed',  level:14, xp:2450, avatarIndex:'1'),
    DuelPlayer(id:'2', username:'Soule',  level:11, xp:1980, avatarIndex:'3'),
    DuelPlayer(id:'3', username:'Fatima', level:13, xp:2200, avatarIndex:'6'),
    DuelPlayer(id:'4', username:'Anli',   level:10, xp:1700, avatarIndex:'7', isOnline: false),
    DuelPlayer(id:'5', username:'Mounir', level:9,  xp:1550, avatarIndex:'5', isOnline: false),
  ];

  void _start(DuelPlayer op) {
    final user = context.read<GameProvider>().currentUser!;
    Navigator.push(context, MaterialPageRoute(builder: (_) => DuelGameScreen(
      p1: DuelPlayer(id: user.id, username: user.username, level: user.level, xp: user.xp, avatarIndex: user.avatarIndex),
      p2: op,
    ))).then((_) => setState(() => _searching = false));
  }

  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Duel en ligne'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: LinearGradient(colors: [AppTheme.comorBlue.withOpacity(0.3), AppTheme.bgCard]), borderRadius: BorderRadius.circular(20)),
        child: Column(children: [
          const Text('⚔️', style: TextStyle(fontSize: 44)),
          const Text('Duel en ligne', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Affronte un joueur en temps réel !', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          const SizedBox(height: 14),
          BlueButton(label: _searching ? 'Recherche...' : 'Recherche rapide', onTap: _searching ? () {} : () async {
            setState(() => _searching = true);
            await Future.delayed(const Duration(seconds: 2));
            if (mounted) _start(_opponents[0]);
          }, loading: _searching),
          const SizedBox(height: 10),
          const Text('ou', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
          const SizedBox(height: 10),
          OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add, size: 16), label: const Text('Créer une salle'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 44), side: const BorderSide(color: AppTheme.divider), foregroundColor: AppTheme.textSecondary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
        ])),
      const SizedBox(height: 22),
      const SectionTitle(title: 'Choisir un adversaire'),
      const SizedBox(height: 12),
      ..._opponents.map((op) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          AvatarWidget(index: op.avatarIndex, size: 42),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(op.username, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
            Row(children: [
              LevelBadge(level: op.level),
              const SizedBox(width: 8),
              Container(width: 6, height: 6, decoration: BoxDecoration(color: op.isOnline ? AppTheme.comorGreen : AppTheme.textMuted, shape: BoxShape.circle)),
              const SizedBox(width: 4),
              Text(op.isOnline ? 'En ligne' : 'Hors ligne', style: TextStyle(color: op.isOnline ? AppTheme.comorGreen : AppTheme.textMuted, fontSize: 11)),
            ]),
          ])),
          XpChip(amount: op.xp),
          const SizedBox(width: 8),
          SizedBox(width: 68, height: 34, child: ElevatedButton(
            onPressed: op.isOnline ? () => _start(op) : null,
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: EdgeInsets.zero),
            child: const Text('Défier', style: TextStyle(fontSize: 12, color: Colors.white)))),
        ]))),
    ])));
}

// ─── DUEL GAME ────────────────────────────────────────────────────
class DuelGameScreen extends StatefulWidget {
  final DuelPlayer p1, p2;
  const DuelGameScreen({super.key, required this.p1, required this.p2});
  @override State<DuelGameScreen> createState() => _DuelGameState();
}
class _DuelGameState extends State<DuelGameScreen> {
  late List<Question> _qs;
  int _idx = 0, _time = 12;
  int? _sel;
  bool _answered = false;
  Timer? _timer;
  final _rng = Random();

  @override void initState() {
    super.initState();
    _qs = QuizData.getRandom(5);
    widget.p1.score = 0; widget.p2.score = 0;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel(); _time = 12;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _time--);
      if (_time <= 0) { t.cancel(); _answer(-1); }
    });
  }

  void _answer(int i) {
    if (_answered) return;
    _timer?.cancel();
    setState(() { _sel = i; _answered = true; });
    if (i == _qs[_idx].correctIndex) widget.p1.score++;
    if (_rng.nextDouble() > 0.4) widget.p2.score++;
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      if (_idx < _qs.length - 1) { setState(() { _idx++; _sel = null; _answered = false; }); _startTimer(); }
      else _showResult();
    });
  }

  void _showResult() {
    final won = widget.p1.score > widget.p2.score;
    showDialog(context: context, barrierDismissible: false, builder: (_) => AlertDialog(
      backgroundColor: AppTheme.bgCard, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(won ? '🏆' : '😔', style: const TextStyle(fontSize: 56)),
        Text(won ? 'Victoire !' : 'Défaite', style: TextStyle(color: won ? AppTheme.comorYellow : AppTheme.comorRed, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('${widget.p1.score} - ${widget.p2.score}', style: const TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
        if (won) ...[const SizedBox(height: 8), const Text('+50 XP  •  +25 pièces', style: TextStyle(color: AppTheme.comorYellow))],
        const SizedBox(height: 18),
        BlueButton(label: 'Accueil', onTap: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainShell()), (_) => false)),
      ]),
    ));
  }

  @override void dispose() { _timer?.cancel(); super.dispose(); }

  @override Widget build(BuildContext context) {
    if (_qs.isEmpty) return const Scaffold(backgroundColor: AppTheme.bgPrimary, body: Center(child: CircularProgressIndicator()));
    final q = _qs[_idx];
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      // Players
      Row(children: [
        _PCard(p: widget.p1, isMe: true),
        Expanded(child: Column(children: [const Text('VS', style: TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.w900, fontSize: 16)), Text('00:${_time.toString().padLeft(2,'0')}', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 12))])),
        _PCard(p: widget.p2, isMe: false),
      ]),
      const SizedBox(height: 12),
      // Progress
      Text('Question ${_idx+1}/5', style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
      const SizedBox(height: 6),
      ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: _time / 12, minHeight: 6, backgroundColor: AppTheme.divider, valueColor: AlwaysStoppedAnimation<Color>(_time > 5 ? AppTheme.comorGreen : AppTheme.comorRed))),
      const SizedBox(height: 14),
      // Question
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18)),
        child: Text(q.text, textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.w600, height: 1.5))),
      const SizedBox(height: 14),
      // Answers
      Expanded(child: ListView.separated(itemCount: q.options.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
        Color bg = AppTheme.bgCard, border = AppTheme.divider;
        if (_answered) {
          if (i == q.correctIndex) { bg = AppTheme.comorGreen.withOpacity(0.18); border = AppTheme.comorGreen; }
          else if (i == _sel) { bg = AppTheme.comorRed.withOpacity(0.18); border = AppTheme.comorRed; }
        }
        return GestureDetector(onTap: _answered ? null : () => _answer(i), child: AnimatedContainer(duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: border)),
          child: Row(children: [
            Container(width: 28, height: 28, decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(7)), child: Center(child: Text(String.fromCharCode(65+i), style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 12)))),
            const SizedBox(width: 10),
            Expanded(child: Text(q.options[i], style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13))),
          ])));
      })),
    ]))));
  }
}
class _PCard extends StatelessWidget {
  final DuelPlayer p; final bool isMe;
  const _PCard({required this.p, required this.isMe});
  Color get col => isMe ? AppTheme.comorGreen : AppTheme.comorBlue;
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(color: col.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: col.withOpacity(0.3))),
    child: Column(children: [AvatarWidget(index: p.avatarIndex, size: 36), const SizedBox(height: 4), Text(p.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 11, fontWeight: FontWeight.bold)), Text('${p.score}', style: TextStyle(color: col, fontSize: 20, fontWeight: FontWeight.w900))]));
}

// ─── SHOP ─────────────────────────────────────────────────────────
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});
  static const _items = [
    {'name':'Indice',       'desc':'Utilise un indice pendant une question', 'icon':'⚡','price':100,'color':0xFFFF9800},
    {'name':'Temps +10s',   'desc':'Ajoute 10 secondes au chrono',           'icon':'⏱️','price':150,'color':0xFF3A75C4},
    {'name':'Double XP',    'desc':'Double tes XP pendant 1 partie',         'icon':'⭐','price':200,'color':0xFFFCD116},
    {'name':'Suppr. pub',   'desc':'Profite sans publicité',                  'icon':'🛡️','price':500,'color':0xFF9C27B0},
  ];
  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    return Scaffold(backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Boutique'), leading: const AppBackButton(), automaticallyImplyLeading: false,
        actions: [Padding(padding: const EdgeInsets.only(right: 16), child: Center(child: CoinChip(amount: user?.coins ?? 0)))]),
      body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _items.length, separatorBuilder: (_, __) => const SizedBox(height: 14), itemBuilder: (_, i) {
        final it = _items[i];
        final color = Color(it['color'] as int);
        return Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(0.25))),
          child: Row(children: [
            Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14)), child: Center(child: Text(it['icon'] as String, style: const TextStyle(fontSize: 26)))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(it['name'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
              Text(it['desc'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, height: 1.3)),
            ])),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                final ok = context.read<GameProvider>().spend(it['price'] as int);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? '✅ Acheté !' : '❌ Pas assez de pièces'), backgroundColor: ok ? AppTheme.comorGreen : AppTheme.comorRed, duration: const Duration(seconds: 2)));
              },
              child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.5))),
                child: Row(mainAxisSize: MainAxisSize.min, children: [const Text('🪙', style: TextStyle(fontSize: 12)), const SizedBox(width: 4), Text('${it['price']}', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13))])),
            ),
          ]));
      }));
  }
}

// ─── BADGES ───────────────────────────────────────────────────────
class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key});
  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    return Scaffold(backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Badges'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: QuizData.badges.length, separatorBuilder: (_, __) => const SizedBox(height: 12), itemBuilder: (_, i) {
        final b = QuizData.badges[i];
        final unlocked = user?.unlockedBadges.contains(b.id) ?? false;
        final prog = (user?.questionsAnswered ?? 0).clamp(0, b.requiredCount);
        return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: unlocked ? Border.all(color: AppTheme.comorYellow.withOpacity(0.4)) : null),
          child: Row(children: [
            Container(width: 50, height: 50, decoration: BoxDecoration(color: unlocked ? AppTheme.comorYellow.withOpacity(0.15) : AppTheme.bgLight, shape: BoxShape.circle),
              child: Center(child: Opacity(opacity: unlocked ? 1.0 : 0.35, child: Text(b.icon, style: const TextStyle(fontSize: 24))))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(b.name, style: TextStyle(color: unlocked ? AppTheme.comorYellow : AppTheme.textSecondary, fontWeight: FontWeight.bold)),
                const Spacer(),
                if (unlocked) const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 16),
              ]),
              Text(b.description, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
              if (!unlocked) ...[const SizedBox(height: 6), XpBar(xp: prog, xpMax: b.requiredCount, height: 5), Text('$prog/${b.requiredCount}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 10))],
            ])),
          ]));
      }));
  }
}

// ─── STATS ────────────────────────────────────────────────────────
class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});
  @override Widget build(BuildContext context) {
    final u = context.watch<GameProvider>().currentUser;
    if (u == null) return const SizedBox();
    final acc = u.questionsAnswered == 0 ? 0.0 : u.correctAnswers / u.questionsAnswered;
    final wrong = u.questionsAnswered - u.correctAnswers;
    return Scaffold(backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Statistiques'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Progression générale', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        AppCard(child: Row(children: [
          SizedBox(width: 96, height: 96, child: Stack(alignment: Alignment.center, children: [
            SizedBox(width: 96, height: 96, child: CircularProgressIndicator(value: acc, strokeWidth: 10, backgroundColor: AppTheme.divider, valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.comorGreen))),
            Text('${(acc*100).toStringAsFixed(0)}%', style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          ])),
          const SizedBox(width: 20),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SR(label: 'Questions', val: '${u.questionsAnswered}', color: AppTheme.textPrimary),
            const SizedBox(height: 6),
            _SR(label: 'Bonnes réponses', val: '${u.correctAnswers}', color: AppTheme.comorGreen),
            const SizedBox(height: 6),
            _SR(label: 'Mauvaises', val: '$wrong', color: AppTheme.comorRed),
          ])),
        ])),
        const SizedBox(height: 20),
        const Text('Par catégorie', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _CBar(label: 'Histoire',     pct: 75, color: AppTheme.comorBlue),
        const SizedBox(height: 10),
        _CBar(label: 'Géographie',   pct: 68, color: AppTheme.comorGreen),
        const SizedBox(height: 10),
        _CBar(label: 'Culture',      pct: 80, color: const Color(0xFF9C27B0)),
        const SizedBox(height: 10),
        _CBar(label: 'Économie',     pct: 55, color: AppTheme.accentOrange),
        const SizedBox(height: 20),
        AppCard(child: Row(children: [const Icon(Icons.timer, color: AppTheme.comorYellow), const SizedBox(width: 12), const Text('Temps de jeu total', style: TextStyle(color: AppTheme.textSecondary)), const Spacer(), const Text('12h 45m', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold))])),
      ])));
  }
}
class _SR extends StatelessWidget {
  final String label, val; final Color color;
  const _SR({required this.label, required this.val, required this.color});
  @override Widget build(BuildContext context) => Row(children: [Expanded(child: Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12))), Text(val, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13))]);
}
class _CBar extends StatelessWidget {
  final String label; final int pct; final Color color;
  const _CBar({required this.label, required this.pct, required this.color});
  @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Expanded(child: Text('▸ $label', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13))), Text('$pct%', style: TextStyle(color: color, fontWeight: FontWeight.bold))]),
    const SizedBox(height: 5),
    ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: pct/100, minHeight: 7, backgroundColor: AppTheme.divider, valueColor: AlwaysStoppedAnimation<Color>(color))),
  ]);
}

// ─── HISTORY ──────────────────────────────────────────────────────
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});
  static const _data = [
    {'mode':'Quiz - Expert',  'score':'8/10', 'xp':'+250 XP', 'time':"Aujourd'hui 14:30", 'won':true},
    {'mode':'Quiz - Moyen',   'score':'6/10', 'xp':'+150 XP', 'time':"Aujourd'hui 10:15", 'won':true},
    {'mode':'Duel - Ahmed',   'score':'Victoire','xp':'+120 XP','time':'Hier 18:30',       'won':true},
    {'mode':'Quiz - Histoire','score':'9/10', 'xp':'+300 XP', 'time':'Hier 15:45',         'won':true},
    {'mode':'Duel - Fatima',  'score':'Défaite','xp':'-80 XP','time':'Hier 12:10',          'won':false},
    {'mode':'Défi quotidien', 'score':'7/10', 'xp':'+180 XP', 'time':'Il y a 2 jours',     'won':true},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Historique'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _data.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
      final h = _data[i]; final won = h['won'] as bool;
      return AppCard(child: Row(children: [
        Container(width: 42, height: 42, decoration: BoxDecoration(color: won ? AppTheme.comorGreen.withOpacity(0.15) : AppTheme.comorRed.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Center(child: Text(won ? '✅' : '❌', style: const TextStyle(fontSize: 18)))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(h['mode'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600)),
          Text(h['time'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(h['score'] as String, style: TextStyle(color: won ? AppTheme.comorGreen : AppTheme.comorRed, fontWeight: FontWeight.bold)),
          Text(h['xp'] as String, style: const TextStyle(color: AppTheme.comorYellow, fontSize: 11)),
        ]),
      ]));
    }));
}

// ─── ACHIEVEMENTS ─────────────────────────────────────────────────
class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});
  static const _ach = [
    {'name':'Premier pas',  'desc':'Réponds à 10 questions',  'icon':'🎯','prog':10, 'max':10,  'done':true},
    {'name':'Connaisseur',  'desc':'Réponds à 100 questions', 'icon':'📚','prog':100,'max':100, 'done':true},
    {'name':'Expert',       'desc':'Réponds à 500 questions', 'icon':'⭐','prog':250,'max':500, 'done':false},
    {'name':'Invincible',   'desc':'Gagne 50 duels',          'icon':'🛡️','prog':28, 'max':50,  'done':false},
    {'name':'Collectionneur','desc':'Obtiens 20 badges',      'icon':'🏅','prog':12, 'max':20,  'done':false},
    {'name':'Assidu',       'desc':'7 jours consécutifs',     'icon':'🔥','prog':5,  'max':7,   'done':false},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Succès'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _ach.length, separatorBuilder: (_, __) => const SizedBox(height: 12), itemBuilder: (_, i) {
      final a = _ach[i]; final done = a['done'] as bool;
      final prog = a['prog'] as int; final max = a['max'] as int;
      return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: done ? Border.all(color: AppTheme.comorYellow.withOpacity(0.4)) : null),
        child: Row(children: [
          Text(a['icon'] as String, style: TextStyle(fontSize: 32, color: done ? null : const Color(0x80FFFFFF))),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(a['name'] as String, style: TextStyle(color: done ? AppTheme.comorYellow : AppTheme.textPrimary, fontWeight: FontWeight.bold)),
              const Spacer(),
              if (done) const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 16) else Text('$prog/$max', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
            ]),
            Text(a['desc'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
            if (!done) ...[const SizedBox(height: 6), XpBar(xp: prog, xpMax: max, height: 5)],
          ])),
        ]));
    }));
}

// ─── SETTINGS ─────────────────────────────────────────────────────
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override State<SettingsScreen> createState() => _SettState();
}
class _SettState extends State<SettingsScreen> {
  bool _notif = true, _sound = true;
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Paramètres'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      _SGroup(title: 'Compte', children: [
        _SItem(icon: Icons.person_outline,   label: 'Compte',          onTap: (){}),
        _SItem(icon: Icons.privacy_tip_outlined, label: 'Confidentialité', onTap: (){}),
      ]),
      const SizedBox(height: 16),
      _SGroup(title: 'Préférences', children: [
        _SToggle(icon: Icons.notifications_outlined, label: 'Notifications', val: _notif, onChange: (v) => setState(() => _notif = v)),
        _SToggle(icon: Icons.volume_up_outlined,     label: 'Son',           val: _sound, onChange: (v) => setState(() => _sound = v)),
        _SItem(icon: Icons.language_outlined, label: 'Langue',  trailing: 'Français', onTap: (){}),
        _SItem(icon: Icons.palette_outlined,  label: 'Thème',   trailing: 'Sombre',   onTap: (){}),
      ]),
      const SizedBox(height: 16),
      _SGroup(title: 'Aide', children: [
        _SItem(icon: Icons.help_outline,    label: 'Aide & FAQ',   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FaqScreen()))),
        _SItem(icon: Icons.rule_outlined,   label: 'Règles du jeu',onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RulesScreen()))),
        _SItem(icon: Icons.info_outline,    label: 'À propos',     onTap: (){}),
      ]),
      const SizedBox(height: 24),
      OutlinedButton(onPressed: () => context.read<GameProvider>().logout().then((_) => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const SplashScreen()), (_) => false)),
        style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50), side: const BorderSide(color: AppTheme.comorRed), foregroundColor: AppTheme.comorRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        child: const Text('Se déconnecter')),
    ]));
}
class _SGroup extends StatelessWidget {
  final String title; final List<Widget> children;
  const _SGroup({required this.title, required this.children});
  @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1)),
    const SizedBox(height: 8),
    Container(decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16)), child: Column(children: children)),
  ]);
}
class _SItem extends StatelessWidget {
  final IconData icon; final String label; final String? trailing; final VoidCallback onTap;
  const _SItem({required this.icon, required this.label, this.trailing, required this.onTap});
  @override Widget build(BuildContext context) => ListTile(leading: Icon(icon, color: AppTheme.textSecondary, size: 20), title: Text(label, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13)),
    trailing: Row(mainAxisSize: MainAxisSize.min, children: [if (trailing != null) Text(trailing!, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)), const SizedBox(width: 4), const Icon(Icons.arrow_forward_ios, size: 12, color: AppTheme.textMuted)]), onTap: onTap);
}
class _SToggle extends StatelessWidget {
  final IconData icon; final String label; final bool val; final ValueChanged<bool> onChange;
  const _SToggle({required this.icon, required this.label, required this.val, required this.onChange});
  @override Widget build(BuildContext context) => ListTile(leading: Icon(icon, color: AppTheme.textSecondary, size: 20), title: Text(label, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13)),
    trailing: Switch(value: val, onChanged: onChange, activeColor: AppTheme.comorBlue));
}

// ─── NOTIFICATIONS ────────────────────────────────────────────────
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const _notifs = [
    {'title':'Nouveau défi quotidien','body':'Relève le défi du jour !','time':'Il y a 5 min','icon':'📅','read':false},
    {'title':'Défi reçu','body':'Ahmed t\'a défié en duel !','time':'Il y a 30 min','icon':'⚔️','read':false},
    {'title':'Badge débloqué','body':'Tu as obtenu le badge "Connaisseur"','time':'Il y a 2h','icon':'🏅','read':true},
    {'title':'Récompense reçue','body':'Tu as reçu 200 XP !','time':'Il y a 3h','icon':'⭐','read':true},
    {'title':'Mise à jour','body':'Une nouvelle version est disponible','time':'Hier','icon':'🔔','read':true},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Notifications'), leading: const AppBackButton(), automaticallyImplyLeading: false,
      actions: [TextButton(onPressed: (){}, child: const Text('Tout lire', style: TextStyle(color: AppTheme.comorBlue, fontSize: 12)))]),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _notifs.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
      final n = _notifs[i]; final read = n['read'] as bool;
      return Container(padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: read ? AppTheme.bgCard : AppTheme.bgLight, borderRadius: BorderRadius.circular(14), border: read ? null : Border.all(color: AppTheme.comorBlue.withOpacity(0.3))),
        child: Row(children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: AppTheme.bgSurface, shape: BoxShape.circle), child: Center(child: Text(n['icon'] as String, style: const TextStyle(fontSize: 20)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(n['title'] as String, style: TextStyle(color: AppTheme.textPrimary, fontWeight: read ? FontWeight.normal : FontWeight.bold, fontSize: 13)),
            Text(n['body'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            Text(n['time'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          ])),
          if (!read) Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.comorBlue, shape: BoxShape.circle)),
        ]));
    }));
}

// ─── TOURNOIS ─────────────────────────────────────────────────────
class TournoiScreen extends StatelessWidget {
  const TournoiScreen({super.key});
  static const _t = [
    {'name':'Tournoi Hebdomadaire','desc':'Participe et gagne des prix !','time':'Fin dans 2j 10h','participants':256,'color':0xFF3A75C4,'active':true},
    {'name':'Tournoi Mensuel',     'desc':'Gros lots à gagner !',          'time':'Fin dans 15j 6h','participants':1034,'color':0xFF009A44,'active':true},
    {'name':'Tournoi National',    'desc':'Réservé aux meilleurs !',       'time':'Fin dans 30j 14h','participants':2048,'color':0xFFFCD116,'active':false},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Tournois'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
      // Hero
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: LinearGradient(colors: [AppTheme.comorYellow.withOpacity(0.2), AppTheme.bgCard]), borderRadius: BorderRadius.circular(20)),
        child: Column(children: const [Text('🏆', style: TextStyle(fontSize: 48)), Text('Tournois', style: TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 6), Text('Compétitions spéciales avec gros lots', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12))])),
      const SizedBox(height: 20),
      ..._t.map((t) {
        final color = Color(t['color'] as int);
        return Container(margin: const EdgeInsets.only(bottom: 14), padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(0.35))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(8)), child: Text(t['name'] as String, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13))),
              const Spacer(),
              Text(t['time'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
            ]),
            const SizedBox(height: 8),
            Text(t['desc'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            const SizedBox(height: 8),
            Row(children: [const Icon(Icons.people, size: 14, color: AppTheme.textMuted), const SizedBox(width: 4), Text('${t['participants']} participants', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11))]),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, height: 40, child: ElevatedButton(onPressed: t['active'] as bool ? () {} : null,
              style: ElevatedButton.styleFrom(backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              child: Text(t['active'] as bool ? 'Participer' : 'Bientôt', style: const TextStyle(color: Colors.white)))),
          ]));
      }),
    ])));
}

// ─── FAQ ──────────────────────────────────────────────────────────
class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});
  static const _faq = [
    {'q':'Comment jouer ?','a':'Réponds aux questions à choix multiples avant la fin du chrono. Chaque bonne réponse te donne des XP et des pièces.'},
    {'q':'Comment gagner des XP ?','a':'Tu gagnes des XP en répondant correctement aux questions. Les séries de bonnes réponses donnent des bonus.'},
    {'q':'Que sont les badges ?','a':'Les badges sont des récompenses obtenues en accomplissant des défis spécifiques (100 questions, 10 duels...).'},
    {'q':'Comment fonctionne le duel ?','a':'Affronte un autre joueur en temps réel. Le joueur avec le plus de bonnes réponses gagne le duel.'},
    {'q':'Questions fréquentes','a':'Pour toute autre question, contacte notre équipe via le formulaire de contact.'},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Aide & FAQ'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _faq.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
      final f = _faq[i];
      return ExpansionTile(
        title: Text(f['q']!, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600, fontSize: 14)),
        iconColor: AppTheme.comorBlue, collapsedIconColor: AppTheme.textMuted,
        backgroundColor: AppTheme.bgCard, collapsedBackgroundColor: AppTheme.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide.none),
        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        children: [Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 14), child: Text(f['a']!, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.5)))],
      );
    }));
}

// ─── RULES ────────────────────────────────────────────────────────
class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});
  static const _rules = [
    {'icon': '✅', 'title': 'Réponds correctement', 'desc': 'Gagne des points et de l\'XP pour chaque bonne réponse.'},
    {'icon': '🔥', 'title': 'Série de bonnes réponses', 'desc': 'Plus ta série est longue, plus ton bonus est élevé.'},
    {'icon': '⚠️', 'title': 'Attention aux pièges !', 'desc': 'Certaines questions contiennent des informations trompeuses.'},
    {'icon': '⏱️', 'title': 'Chrono', 'desc': 'Réponds avant la fin du temps imparti pour gagner plus de points.'},
    {'icon': '⚔️', 'title': 'Duels', 'desc': 'En duel, le joueur avec le plus de bonnes réponses gagne.'},
    {'icon': '🎓', 'title': 'Académie', 'desc': 'Apprends les leçons avant de jouer pour améliorer tes résultats.'},
  ];
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Règles du jeu'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _rules.length, separatorBuilder: (_, __) => const SizedBox(height: 12), itemBuilder: (_, i) {
      final r = _rules[i];
      return AppCard(child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(r['icon']!, style: const TextStyle(fontSize: 22)))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(r['title']!, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(r['desc']!, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.4)),
        ])),
      ]));
    }));
}

// ─── AVATAR ───────────────────────────────────────────────────────
class AvatarScreen extends StatelessWidget {
  const AvatarScreen({super.key});
  static const _avatars = ['😊','👨','👩','🧑','👦','👧','🧔','👱','🧓','👴','🧑‍💻','👨‍🎓','👩‍🎓','🧑‍🏫','👮','🦸','🧙','🧝'];
  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    return Scaffold(backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Choisir un avatar'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Sélectionne ton avatar', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 20),
        Expanded(child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 14, mainAxisSpacing: 14),
          itemCount: _avatars.length,
          itemBuilder: (_, i) {
            final selected = user?.avatarIndex == '$i';
            return GestureDetector(
              onTap: () { context.read<GameProvider>().updateAvatar('$i'); Navigator.pop(context); },
              child: Container(decoration: BoxDecoration(color: selected ? AppTheme.comorBlue.withOpacity(0.2) : AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: selected ? AppTheme.comorBlue : AppTheme.divider, width: selected ? 2 : 1)),
                child: Center(child: Text(_avatars[i], style: const TextStyle(fontSize: 34)))),
            );
          })),
      ])));
  }
}
