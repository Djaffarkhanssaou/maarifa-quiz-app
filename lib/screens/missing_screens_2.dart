part of 'screens_impl.dart';

// ─── PROFIL PUBLIC D'UN JOUEUR ────────────────────────────────────
class PublicProfileScreen extends StatelessWidget {
  final DuelPlayer player;
  const PublicProfileScreen({super.key, required this.player});

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
        Row(children: [const AppBackButton(), const Spacer(), IconButton(icon: const Icon(Icons.more_vert, color: AppTheme.textMuted), onPressed: () {})]),
        const SizedBox(height: 10),
        AvatarWidget(index: player.avatarIndex, size: 80, showBorder: true),
        const SizedBox(height: 10),
        Text(player.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
        Text('Expert niveau ${player.level}', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 13)),
        const SizedBox(height: 16),
        // Stats row
        AppCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _PStat(label: 'Niveau', value: '${player.level}'),
          Container(width: 1, height: 40, color: AppTheme.divider),
          _PStat(label: 'XP', value: '${player.xp}'),
          Container(width: 1, height: 40, color: AppTheme.divider),
          const _PStat(label: 'Taux réussite', value: '78%'),
        ])),
        const SizedBox(height: 16),
        // Stats details
        AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Statistiques', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: const [
            _PStat2(icon: '🏆', label: 'Victoires',     value: '128'),
            _PStat2(icon: '⚔️', label: 'Duels gagnés', value: '86'),
            _PStat2(icon: '⭐', label: 'Meilleur score', value: '1980'),
          ]),
        ])),
        const SizedBox(height: 16),
        // Badges
        AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [const Text('Badges', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)), const Spacer(), TextButton(onPressed: () {}, child: const Text('Voir tout', style: TextStyle(color: AppTheme.comorBlue, fontSize: 12)))]),
          const SizedBox(height: 10),
          Row(children: ['🥉','🥈','🥇','💎','🌍'].map((b) => Container(margin: const EdgeInsets.only(right: 10), width: 44, height: 44, decoration: BoxDecoration(color: AppTheme.comorYellow.withOpacity(0.1), shape: BoxShape.circle, border: Border.all(color: AppTheme.comorYellow.withOpacity(0.3))), child: Center(child: Text(b, style: const TextStyle(fontSize: 22))))).toList(),
          ),
        ])),
        const SizedBox(height: 20),
        BlueButton(label: 'Défier en duel', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DuelGameScreen(
          p1: DuelPlayer(id: 'me', username: 'Moi', level: 12, xp: 2150),
          p2: player,
        )))),
        const SizedBox(height: 10),
        OutlinedButton(onPressed: () {},
          style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 48), side: const BorderSide(color: AppTheme.divider), foregroundColor: AppTheme.textSecondary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Ajouter ami')),
      ]))),
    );
  }
}
class _PStat extends StatelessWidget {
  final String label, value;
  const _PStat({required this.label, required this.value});
  @override Widget build(BuildContext context) => Column(children: [
    Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
  ]);
}
class _PStat2 extends StatelessWidget {
  final String icon, label, value;
  const _PStat2({required this.icon, required this.label, required this.value});
  @override Widget build(BuildContext context) => Column(children: [
    Text(icon, style: const TextStyle(fontSize: 22)),
    const SizedBox(height: 4),
    Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
    Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
  ]);
}

// ─── PERSONNALISATION DU PROFIL ───────────────────────────────────
class ProfileCustomScreen extends StatefulWidget {
  const ProfileCustomScreen({super.key});
  @override State<ProfileCustomScreen> createState() => _ProfileCustomState();
}
class _ProfileCustomState extends State<ProfileCustomScreen> {
  String _selectedFrame = 'none';
  String _selectedTitle = 'Explorateur';
  String _selectedColor = '0xFF3A75C4';

  static const _frames = ['none', 'or', 'argent', 'bronze', 'diamant'];
  static const _titles = ['Explorateur', 'Connaisseur historique', 'Géographe', 'Champion', 'Légende'];
  static const _colors = ['0xFF3A75C4','0xFF009A44','0xFFFCD116','0xFFCE1126','0xFF9C27B0','0xFFFF6D00'];

  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Personnaliser'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Preview
        Center(child: Column(children: [
          AvatarWidget(index: user?.avatarIndex ?? '0', size: 80, showBorder: true),
          const SizedBox(height: 10),
          Text(user?.username ?? 'Joueur', style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          Container(margin: const EdgeInsets.only(top: 4), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: Color(int.parse(_selectedColor)), borderRadius: BorderRadius.circular(12)),
            child: Text(_selectedTitle, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))),
        ])),
        const SizedBox(height: 24),
        // Pseudo
        const Text('Pseudo', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 8),
        Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Text(user?.username ?? 'Joueur', style: const TextStyle(color: AppTheme.textPrimary)),
            const Spacer(),
            const Icon(Icons.edit, color: AppTheme.textMuted, size: 16),
          ])),
        const SizedBox(height: 20),
        // Cadre
        const Text('Cadre', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 8),
        Row(children: _frames.map((f) => GestureDetector(
          onTap: () => setState(() => _selectedFrame = f),
          child: Container(margin: const EdgeInsets.only(right: 10), width: 52, height: 52, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12), border: Border.all(color: _selectedFrame == f ? AppTheme.comorYellow : AppTheme.divider, width: _selectedFrame == f ? 2 : 1)),
            child: Center(child: Text(f == 'none' ? '⬜' : f == 'or' ? '🥇' : f == 'argent' ? '🥈' : f == 'bronze' ? '🥉' : '💎', style: const TextStyle(fontSize: 24)))),
        )).toList()),
        const SizedBox(height: 20),
        // Titre
        const Text('Titre', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: _titles.map((t) => GestureDetector(
          onTap: () => setState(() => _selectedTitle = t),
          child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: _selectedTitle == t ? AppTheme.comorBlue.withOpacity(0.2) : AppTheme.bgCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: _selectedTitle == t ? AppTheme.comorBlue : AppTheme.divider)),
            child: Text(t, style: TextStyle(color: _selectedTitle == t ? AppTheme.comorBlue : AppTheme.textSecondary, fontSize: 12))),
        )).toList()),
        const SizedBox(height: 20),
        // Couleur
        const Text('Couleur du profil', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        const SizedBox(height: 8),
        Row(children: _colors.map((c) => GestureDetector(
          onTap: () => setState(() => _selectedColor = c),
          child: Container(margin: const EdgeInsets.only(right: 10), width: 36, height: 36, decoration: BoxDecoration(color: Color(int.parse(c)), shape: BoxShape.circle, border: Border.all(color: _selectedColor == c ? Colors.white : Colors.transparent, width: 3))),
        )).toList()),
        const SizedBox(height: 28),
        BlueButton(label: 'Enregistrer', onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Profil mis à jour !'), backgroundColor: AppTheme.comorGreen)); }),
      ])),
    );
  }
}

// ─── CATÉGORIES SCREEN ────────────────────────────────────────────
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Catégories'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: QuizData.categories.length, separatorBuilder: (_, __) => const SizedBox(height: 14), itemBuilder: (_, i) {
        final key = QuizData.categories.keys.elementAt(i);
        final cat = QuizData.categories[key]!;
        final color = Color(cat['color'] as int);
        final progresses = [75, 68, 80, 55, 40, 60];
        final progress = progresses[i % progresses.length];
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(mode: 'solo', category: key))),
          child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.3))),
            child: Column(children: [
              Row(children: [
                Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14)), child: Center(child: Text(cat['icon'] as String, style: const TextStyle(fontSize: 26)))),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(cat['name'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('${cat['count']} questions', style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                ])),
                Text('$progress%', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
              ]),
              const SizedBox(height: 12),
              ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: progress / 100, minHeight: 7, backgroundColor: AppTheme.divider, valueColor: AlwaysStoppedAnimation<Color>(color))),
            ])),
        );
      }),
    );
  }
}

// ─── NIVEAUX SCREEN ───────────────────────────────────────────────
class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});
  static const _levels = [
    {'name':'Débutant', 'range':'Niveau 1 - 10', 'key':'debutant','color':0xFF009A44,'icon':'🟢','desc':'Questions simples pour commencer','locked':false},
    {'name':'Confirmé', 'range':'Niveau 11 - 20','key':'confirme','color':0xFFFCD116,'icon':'🟡','desc':'Questions de niveau moyen',        'locked':false},
    {'name':'Expert',   'range':'Niveau 21 - 30','key':'expert',  'color':0xFFCE1126,'icon':'🔴','desc':'Questions difficiles',             'locked':false},
    {'name':'Maître',   'range':'Niveau 31 - 40','key':'maitre',  'color':0xFF9C27B0,'icon':'🟣','desc':'Questions très difficiles',        'locked':true},
    {'name':'Légende',  'range':'Niveau 41 - 50','key':'legende', 'color':0xFFFCD116,'icon':'⭐','desc':'Pour les experts absolus',         'locked':true},
  ];
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Niveaux'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView.separated(padding: const EdgeInsets.all(20), itemCount: _levels.length, separatorBuilder: (_, __) => const SizedBox(height: 12), itemBuilder: (_, i) {
      final lv = _levels[i];
      final color = Color(lv['color'] as int);
      final locked = lv['locked'] as bool;
      return GestureDetector(
        onTap: locked ? null : () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(mode: 'solo', difficulty: lv['key'] as String))),
        child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: locked ? AppTheme.divider : color.withOpacity(0.4))),
          child: Row(children: [
            Container(width: 52, height: 52, decoration: BoxDecoration(color: locked ? AppTheme.bgLight : color.withOpacity(0.15), shape: BoxShape.circle), child: Center(child: Text(locked ? '🔒' : lv['icon'] as String, style: const TextStyle(fontSize: 24)))),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(lv['name'] as String, style: TextStyle(color: locked ? AppTheme.textMuted : AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              Text(lv['range'] as String, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
              Text(lv['desc'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            ])),
            if (!locked) ...[Icon(Icons.check_circle, color: color, size: 20), const SizedBox(width: 4)],
            if (!locked) Icon(Icons.arrow_forward_ios, size: 13, color: color),
          ])),
      );
    }),
  );
}

// ─── ANTI-TRICHE SCREENS ──────────────────────────────────────────
class AntiCheatDetectionScreen extends StatelessWidget {
  const AntiCheatDetectionScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgPrimary,
    body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(children: [
      const SizedBox(height: 40),
      Container(width: 80, height: 80, decoration: BoxDecoration(color: AppTheme.comorRed.withOpacity(0.15), shape: BoxShape.circle, border: Border.all(color: AppTheme.comorRed.withOpacity(0.5))),
        child: const Center(child: Icon(Icons.warning_amber_rounded, color: AppTheme.comorRed, size: 44))),
      const SizedBox(height: 20),
      const Text('Comportement suspect détecté !', style: TextStyle(color: AppTheme.comorRed, fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
      const SizedBox(height: 10),
      const Text('Tes réponses sont trop rapides.\nVeuillez jouer de manière équitable.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.5)),
      const SizedBox(height: 24),
      AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
        Text('Détails', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        _CheatRow(label: 'Temps moyen par question', value: '1.2 sec', warn: true),
        SizedBox(height: 8),
        _CheatRow(label: 'Temps minimum requis', value: '5.0 sec', warn: false),
      ])),
      const SizedBox(height: 20),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppTheme.comorRed.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.comorRed.withOpacity(0.3))),
        child: const Text('Ralentis un peu et prends le temps de réfléchir.\nLa triche peut entraîner une suspension de compte.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.5))),
      const Spacer(),
      BlueButton(label: "J'ai compris", onTap: () => Navigator.pop(context), color: AppTheme.comorRed),
    ]))),
  );
}
class _CheatRow extends StatelessWidget {
  final String label, value; final bool warn;
  const _CheatRow({required this.label, required this.value, required this.warn});
  @override Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13))),
    Text(value, style: TextStyle(color: warn ? AppTheme.comorRed : AppTheme.comorGreen, fontWeight: FontWeight.bold, fontSize: 13)),
  ]);
}

class AntiCheatStatsScreen extends StatelessWidget {
  const AntiCheatStatsScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Statistiques anti-triche'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Status card
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppTheme.comorGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(18), border: Border.all(color: AppTheme.comorGreen.withOpacity(0.4))),
        child: Row(children: [
          Container(width: 52, height: 52, decoration: BoxDecoration(color: AppTheme.comorGreen.withOpacity(0.2), shape: BoxShape.circle), child: const Center(child: Icon(Icons.shield, color: AppTheme.comorGreen, size: 28))),
          const SizedBox(width: 14),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
            Text('Ton comportement', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            Text('Propre', style: TextStyle(color: AppTheme.comorGreen, fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Aucun comportement suspect', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          ]),
        ])),
      const SizedBox(height: 20),
      const Text('Détails', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      AppCard(child: Column(children: const [
        _StatLine(label: 'Temps moyen par question', value: '8.6 sec'),
        Divider(color: AppTheme.divider, height: 20),
        _StatLine(label: 'Réponses trop rapides', value: '0'),
        Divider(color: AppTheme.divider, height: 20),
        _StatLine(label: 'Avertissements', value: '0'),
        Divider(color: AppTheme.divider, height: 20),
        _StatLine(label: 'Parties jouées', value: '58'),
        Divider(color: AppTheme.divider, height: 20),
        _StatLine(label: 'Taux de fair-play', value: '100%', highlight: true),
      ])),
      const SizedBox(height: 16),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppTheme.comorGreen.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.comorGreen.withOpacity(0.3))),
        child: const Row(children: [Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 18), SizedBox(width: 8), Expanded(child: Text('Continue comme ça ! Ton jeu est équitable et respecte les règles.', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.4)))])),
    ])),
  );
}
class _StatLine extends StatelessWidget {
  final String label, value; final bool highlight;
  const _StatLine({required this.label, required this.value, this.highlight = false});
  @override Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13))),
    Text(value, style: TextStyle(color: highlight ? AppTheme.comorGreen : AppTheme.textPrimary, fontWeight: FontWeight.bold)),
  ]);
}

// ─── REVUE DES QUESTIONS ──────────────────────────────────────────
class ReviewQuestionsScreen extends StatefulWidget {
  final List<Question> questions;
  final List<int> userAnswers;
  const ReviewQuestionsScreen({super.key, required this.questions, required this.userAnswers});
  @override State<ReviewQuestionsScreen> createState() => _ReviewState();
}
class _ReviewState extends State<ReviewQuestionsScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  @override void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }
  @override void dispose() { _tab.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) {
    final correct = widget.questions.where((q) { final i = widget.questions.indexOf(q); return widget.userAnswers[i] == q.correctIndex; }).toList();
    final incorrect = widget.questions.where((q) { final i = widget.questions.indexOf(q); return widget.userAnswers[i] != q.correctIndex; }).toList();
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Revue des questions'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: Column(children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: [
          _RevStat(label: 'Total', value: '${widget.questions.length}', color: AppTheme.textPrimary),
          const SizedBox(width: 16),
          _RevStat(label: 'Correctes', value: '${correct.length}', color: AppTheme.comorGreen),
          const SizedBox(width: 16),
          _RevStat(label: 'Incorrectes', value: '${incorrect.length}', color: AppTheme.comorRed),
        ])),
        const SizedBox(height: 12),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Container(
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: TabBar(controller: _tab, indicator: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(10)),
            indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent,
            tabs: const [Tab(text: 'Toutes'), Tab(text: 'Correctes'), Tab(text: 'Incorrectes')],
            labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12), unselectedLabelColor: AppTheme.textMuted),
        )),
        Expanded(child: TabBarView(controller: _tab, children: [
          _QList(questions: widget.questions, userAnswers: widget.userAnswers),
          _QList(questions: correct, userAnswers: correct.map((q) => q.correctIndex).toList()),
          _QList(questions: incorrect, userAnswers: incorrect.map((_) => -1).toList()),
        ])),
      ]),
    );
  }
}
class _RevStat extends StatelessWidget {
  final String label, value; final Color color;
  const _RevStat({required this.label, required this.value, required this.color});
  @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
    Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
  ]);
}
class _QList extends StatelessWidget {
  final List<Question> questions; final List<int> userAnswers;
  const _QList({required this.questions, required this.userAnswers});
  @override Widget build(BuildContext context) => ListView.separated(padding: const EdgeInsets.all(16), itemCount: questions.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
    final q = questions[i];
    final ua = i < userAnswers.length ? userAnswers[i] : -1;
    final correct = ua == q.correctIndex;
    return Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: correct ? AppTheme.comorGreen.withOpacity(0.3) : AppTheme.comorRed.withOpacity(0.3))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(correct ? Icons.check_circle : Icons.cancel, color: correct ? AppTheme.comorGreen : AppTheme.comorRed, size: 16), const SizedBox(width: 8), Expanded(child: Text(q.text, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13, fontWeight: FontWeight.w600, height: 1.4)))]),
        const SizedBox(height: 8),
        Text('Bonne réponse : ${q.options[q.correctIndex]}', style: const TextStyle(color: AppTheme.comorGreen, fontSize: 12)),
        if (!correct && ua >= 0 && ua < q.options.length) Text('Ta réponse : ${q.options[ua]}', style: const TextStyle(color: AppTheme.comorRed, fontSize: 12)),
        const SizedBox(height: 6),
        Text(q.explanation, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, height: 1.4)),
      ]));
  });
}

// ─── QUESTIONS RATÉES ─────────────────────────────────────────────
class MissedQuestionsScreen extends StatelessWidget {
  const MissedQuestionsScreen({super.key});
  @override Widget build(BuildContext context) {
    final missed = QuizData.getRandom(5);
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(title: const Text('Questions ratées'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(20), child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18)),
          child: Row(children: [
            Container(width: 54, height: 54, decoration: BoxDecoration(color: AppTheme.comorRed.withOpacity(0.15), borderRadius: BorderRadius.circular(14)), child: const Center(child: Text('😅', style: TextStyle(fontSize: 28)))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Ne t\'inquiète pas !', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Apprends de tes erreurs et reviens encore plus fort.\nTu as ${missed.length} questions à revoir.', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.4)),
            ])),
          ])),
        ),
        Expanded(child: ListView.separated(padding: const EdgeInsets.symmetric(horizontal: 20), itemCount: missed.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
          final q = missed[i];
          return AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(q.text, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13, fontWeight: FontWeight.w600, height: 1.4)),
            const SizedBox(height: 8),
            Row(children: [const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 14), const SizedBox(width: 6), Text('Bonne réponse : ${q.options[q.correctIndex]}', style: const TextStyle(color: AppTheme.comorGreen, fontSize: 12))]),
            const SizedBox(height: 4),
            Text(q.explanation, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, height: 1.3)),
          ]));
        })),
        Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppTheme.comorYellow.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.comorYellow.withOpacity(0.3))),
            child: const Row(children: [Text('💡', style: TextStyle(fontSize: 18)), SizedBox(width: 8), Expanded(child: Text('Relis les explications et réessaie pour mieux comprendre.', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)))])),
          const SizedBox(height: 12),
          BlueButton(label: 'Revoir maintenant', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(mode: 'review'))), color: AppTheme.comorRed),
        ])),
      ]),
    );
  }
}

// ─── EXPLICATION DÉTAILLÉE ────────────────────────────────────────
class DetailedExplanationScreen extends StatelessWidget {
  final Question question;
  final int userAnswer;
  const DetailedExplanationScreen({super.key, required this.question, required this.userAnswer});

  @override Widget build(BuildContext context) {
    final correct = userAnswer == question.correctIndex;
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.all(20), child: Row(children: [
          const AppBackButton(), const SizedBox(width: 12),
          const Text('Explication', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const Spacer(),
          IconButton(icon: const Icon(Icons.bookmark_border, color: AppTheme.textMuted), onPressed: () {}),
        ])),
        Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Result banner
          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(
            color: correct ? AppTheme.comorGreen.withOpacity(0.1) : AppTheme.comorRed.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: correct ? AppTheme.comorGreen.withOpacity(0.4) : AppTheme.comorRed.withOpacity(0.4))),
            child: Row(children: [
              Text(correct ? '✅' : '❌', style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(correct ? 'Bonne réponse !' : 'Dommage !', style: TextStyle(color: correct ? AppTheme.comorGreen : AppTheme.comorRed, fontWeight: FontWeight.bold)),
                if (!correct) Text('Bonne réponse : ${question.options[question.correctIndex]}', style: const TextStyle(color: AppTheme.comorGreen, fontSize: 12)),
              ])),
              if (correct) const Text('+20 XP', style: TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold)),
            ])),
          const SizedBox(height: 20),
          // Question
          const Text('Question', style: TextStyle(color: AppTheme.textMuted, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
          const SizedBox(height: 8),
          Text(question.text, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600, height: 1.5)),
          const SizedBox(height: 20),
          // All answers
          ...question.options.asMap().entries.map((e) {
            final idx = e.key; final opt = e.value;
            Color bg = AppTheme.bgCard; Color border = AppTheme.divider; Color tc = AppTheme.textPrimary;
            if (idx == question.correctIndex) { bg = AppTheme.comorGreen.withOpacity(0.15); border = AppTheme.comorGreen; tc = AppTheme.comorGreen; }
            else if (idx == userAnswer) { bg = AppTheme.comorRed.withOpacity(0.15); border = AppTheme.comorRed; tc = AppTheme.comorRed; }
            return Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: border)),
              child: Row(children: [
                Container(width: 26, height: 26, decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(6)), child: Center(child: Text(String.fromCharCode(65+idx), style: TextStyle(color: tc, fontWeight: FontWeight.bold, fontSize: 12)))),
                const SizedBox(width: 10),
                Expanded(child: Text(opt, style: TextStyle(color: tc, fontSize: 13))),
                if (idx == question.correctIndex) const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 16),
              ]));
          }),
          const SizedBox(height: 20),
          // Explication
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.comorBlue.withOpacity(0.3))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [Icon(Icons.info_outline, color: AppTheme.comorBlue, size: 16), SizedBox(width: 6), Text('Explication', style: TextStyle(color: AppTheme.comorBlue, fontWeight: FontWeight.bold))]),
              const SizedBox(height: 8),
              Text(question.explanation, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.6)),
            ])),
        ]))),
        Padding(padding: const EdgeInsets.all(16), child: BlueButton(label: 'Question suivante', onTap: () => Navigator.pop(context))),
      ])),
    );
  }
}
