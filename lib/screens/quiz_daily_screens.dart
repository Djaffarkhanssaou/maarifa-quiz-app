part of 'screens_impl.dart';

// ─── MODE SELECTION ───────────────────────────────────────────────
class ModeSelectionScreen extends StatelessWidget {
  const ModeSelectionScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary,
    appBar: AppBar(title: const Text('Choisir un niveau'), leading: const AppBackButton(), automaticallyImplyLeading: false),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      _LevelTile(icon: '🟢', label: 'Débutant',  desc: 'Questions simples pour commencer', color: AppTheme.comorGreen,  key2: 'debutant'),
      const SizedBox(height: 12),
      _LevelTile(icon: '🟡', label: 'Confirmé',  desc: 'Questions de niveau moyen',       color: AppTheme.comorYellow, key2: 'confirme'),
      const SizedBox(height: 12),
      _LevelTile(icon: '🔴', label: 'Expert',    desc: 'Questions difficiles',             color: AppTheme.comorRed,    key2: 'expert'),
      const SizedBox(height: 12),
      _LevelTile(icon: '🟣', label: 'Maître',    desc: 'Questions très difficiles',        color: const Color(0xFF9C27B0), key2: 'maitre'),
    ]));
}
class _LevelTile extends StatelessWidget {
  final String icon, label, desc, key2; final Color color;
  const _LevelTile({super.key, required this.icon, required this.label, required this.desc, required this.color, required this.key2});
  @override Widget build(BuildContext context) => GestureDetector(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(mode: 'solo', difficulty: key2))),
    child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.4))),
      child: Row(children: [
        Text(icon, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold)),
          Text(desc, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
        ])),
        Icon(Icons.arrow_forward_ios, size: 14, color: color),
      ])),
  );
}

// ─── QUIZ SCREEN ──────────────────────────────────────────────────
class QuizScreen extends StatefulWidget {
  final String mode;
  final String? difficulty, category;
  const QuizScreen({super.key, required this.mode, this.difficulty, this.category});
  @override State<QuizScreen> createState() => _QuizState();
}
class _QuizState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<Question> _qs;
  int _idx = 0, _score = 0, _serie = 0, _time = 15;
  int? _sel;
  bool _answered = false;
  Timer? _timer;
  late AnimationController _timerCtrl;
  late Animation<Color?> _timerColor;
  final _sw = Stopwatch();

  @override void initState() {
    super.initState();
    _qs = QuizData.getRandom(10, category: widget.category, difficulty: widget.difficulty);
    _timerCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 15))..forward();
    _timerColor = ColorTween(begin: AppTheme.comorGreen, end: AppTheme.comorRed).animate(_timerCtrl);
    _startTimer(); _sw.start();
  }

  void _startTimer() {
    _timer?.cancel(); _time = 15; _timerCtrl.reset(); _timerCtrl.forward();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _time--);
      if (_time <= 0) { t.cancel(); _answer(-1); }
    });
  }

  void _answer(int i) {
    if (_answered) return;
    _timer?.cancel(); _timerCtrl.stop();
    setState(() { _sel = i; _answered = true; });
    if (i == _qs[_idx].correctIndex) { _score++; _serie++; } else { _serie = 0; }
    Future.delayed(const Duration(milliseconds: 1800), _next);
  }

  void _next() {
    if (!mounted) return;
    if (_idx < _qs.length - 1) {
      setState(() { _idx++; _sel = null; _answered = false; });
      _startTimer();
    } else {
      _sw.stop();
      final xp = _score * 20 + (_serie > 3 ? 30 : 0);
      context.read<GameProvider>().addResult(GameResult(score: _score, total: _qs.length, xpGained: xp, coinsGained: _score * 10, serie: _serie, duration: _sw.elapsed, mode: widget.mode));
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultScreen(score: _score, total: _qs.length, xp: xp, coins: _score * 10, serie: _serie, dur: _sw.elapsed)));
    }
  }

  @override void dispose() { _timer?.cancel(); _timerCtrl.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) {
    if (_qs.isEmpty) return const Scaffold(backgroundColor: AppTheme.bgPrimary, body: Center(child: Text('Aucune question', style: TextStyle(color: AppTheme.textPrimary))));
    final q = _qs[_idx];
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
      // Header
      Row(children: [
        const AppBackButton(),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          DifficultyBadge(difficulty: q.difficulty),
          Text('Question ${_idx + 1}/${_qs.length}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ])),
        AnimatedBuilder(animation: _timerColor, builder: (_, __) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: (_timerColor.value ?? AppTheme.comorGreen).withOpacity(0.15), borderRadius: BorderRadius.circular(20), border: Border.all(color: (_timerColor.value ?? AppTheme.comorGreen).withOpacity(0.5))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.timer_outlined, size: 14, color: _timerColor.value ?? AppTheme.comorGreen),
            const SizedBox(width: 4),
            Text('00:${_time.toString().padLeft(2, '0')}', style: TextStyle(color: _timerColor.value ?? AppTheme.comorGreen, fontWeight: FontWeight.bold, fontSize: 13)),
          ]),
        )),
      ]),
      const SizedBox(height: 14),
      // Question card
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: (_idx + 1) / _qs.length, minHeight: 4, backgroundColor: AppTheme.divider, valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.comorBlue))),
        const SizedBox(height: 14),
        if (q.isPiege) Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: AppTheme.comorRed.withOpacity(0.12), borderRadius: BorderRadius.circular(8), border: Border.all(color: AppTheme.comorRed.withOpacity(0.4))),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.warning_amber, color: AppTheme.comorRed, size: 14), SizedBox(width: 5), Text('ATTENTION ! Question piège', style: TextStyle(color: AppTheme.comorRed, fontSize: 11, fontWeight: FontWeight.bold))])),
        Text(q.text, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600, height: 1.5)),
        if (_serie > 0) ...[const SizedBox(height: 8), Row(children: [const Text('🔥 Série : ', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)), Text('$_serie', style: const TextStyle(color: AppTheme.accentOrange, fontWeight: FontWeight.bold, fontSize: 11)), const SizedBox(width: 12), const Text('Score : ', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)), Text('$_score', style: const TextStyle(color: AppTheme.comorGreen, fontWeight: FontWeight.bold, fontSize: 11))])],
      ])),
      const SizedBox(height: 14),
      // Answers
      Expanded(child: ListView.separated(itemCount: q.options.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, i) {
        Color bg = AppTheme.bgCard, border = AppTheme.divider, tc = AppTheme.textPrimary;
        if (_answered) {
          if (i == q.correctIndex) { bg = AppTheme.comorGreen.withOpacity(0.18); border = AppTheme.comorGreen; tc = AppTheme.comorGreen; }
          else if (i == _sel) { bg = AppTheme.comorRed.withOpacity(0.18); border = AppTheme.comorRed; tc = AppTheme.comorRed; }
        }
        return GestureDetector(onTap: _answered ? null : () => _answer(i), child: AnimatedContainer(duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: border)),
          child: Row(children: [
            Container(width: 30, height: 30, decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(8)), child: Center(child: Text(String.fromCharCode(65 + i), style: TextStyle(color: tc, fontWeight: FontWeight.bold, fontSize: 13)))),
            const SizedBox(width: 12),
            Expanded(child: Text(q.options[i], style: TextStyle(color: tc, fontSize: 13, height: 1.3))),
            if (_answered && i == q.correctIndex) const Icon(Icons.check_circle, color: AppTheme.comorGreen, size: 18),
            if (_answered && i == _sel && i != q.correctIndex) const Icon(Icons.cancel, color: AppTheme.comorRed, size: 18),
          ])));
      })),
      // Explanation
      if (_answered) Container(margin: const EdgeInsets.only(top: 12), padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: (_sel == q.correctIndex ? AppTheme.comorGreen : AppTheme.comorRed).withOpacity(0.1), borderRadius: BorderRadius.circular(14), border: Border.all(color: (_sel == q.correctIndex ? AppTheme.comorGreen : AppTheme.comorRed).withOpacity(0.3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(_sel == q.correctIndex ? '✅ Bonne réponse !' : '❌ Dommage !', style: TextStyle(color: _sel == q.correctIndex ? AppTheme.comorGreen : AppTheme.comorRed, fontWeight: FontWeight.bold, fontSize: 13)),
            const Spacer(),
            if (_sel == q.correctIndex) const Text('+20 XP', style: TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold, fontSize: 12)),
          ]),
          const SizedBox(height: 6),
          Text(q.explanation, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.4)),
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, height: 40, child: ElevatedButton(onPressed: _next,
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: Text(_idx < _qs.length - 1 ? 'Continuer' : 'Résultats', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)))),
        ])),
    ]))));
  }
}

// ─── RESULT ───────────────────────────────────────────────────────
class ResultScreen extends StatefulWidget {
  final int score, total, xp, coins, serie;
  final Duration dur;
  const ResultScreen({super.key, required this.score, required this.total, required this.xp, required this.coins, required this.serie, required this.dur});
  @override State<ResultScreen> createState() => _ResState();
}
class _ResState extends State<ResultScreen> with TickerProviderStateMixin {
  late ConfettiController _conf;
  late AnimationController _sc;
  late Animation<double> _sanim;
  @override void initState() {
    super.initState();
    _conf = ConfettiController(duration: const Duration(seconds: 3));
    _sc = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _sanim = Tween<double>(begin: 0, end: widget.score.toDouble()).animate(CurvedAnimation(parent: _sc, curve: Curves.easeOut));
    if (widget.score >= widget.total ~/ 2) _conf.play();
    _sc.forward();
  }
  @override void dispose() { _conf.dispose(); _sc.dispose(); super.dispose(); }
  bool get _good => widget.score >= widget.total * 0.6;
  @override Widget build(BuildContext context) {
    final m = widget.dur.inMinutes, s = widget.dur.inSeconds % 60;
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: Stack(children: [
      Align(alignment: Alignment.topCenter, child: ConfettiWidget(confettiController: _conf, blastDirectionality: BlastDirectionality.explosive, colors: const [AppTheme.comorYellow, AppTheme.comorGreen, AppTheme.comorBlue, AppTheme.comorRed], numberOfParticles: 25, emissionFrequency: 0.05)),
      SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [
        const SizedBox(height: 20),
        TweenAnimationBuilder<double>(tween: Tween(begin: 0.5, end: 1.0), duration: const Duration(milliseconds: 600), curve: Curves.elasticOut, builder: (_, v, ch) => Transform.scale(scale: v, child: ch), child: Text(widget.score == widget.total ? '🏆' : (_good ? '🥇' : '😅'), style: const TextStyle(fontSize: 80))),
        const SizedBox(height: 14),
        Text(widget.score == widget.total ? '🏆 Parfait !' : (_good ? '🎉 Félicitations !' : '😅 Continue !'), style: const TextStyle(color: AppTheme.textPrimary, fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Tu as terminé le quiz', style: TextStyle(color: AppTheme.textSecondary)),
        const SizedBox(height: 28),
        Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(22)), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            AnimatedBuilder(animation: _sanim, builder: (_, __) => Text('${_sanim.value.round()}', style: const TextStyle(color: AppTheme.textPrimary, fontSize: 54, fontWeight: FontWeight.w900))),
            Text('/${widget.total}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 30, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 18),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _Stat(icon: '⭐', val: '+${widget.xp} XP', label: 'XP gagnés', color: AppTheme.comorYellow),
            _Stat(icon: '🔥', val: '${widget.serie}',  label: 'Série max',  color: AppTheme.accentOrange),
            _Stat(icon: '⏱️', val: '$m:${s.toString().padLeft(2, '0')}', label: 'Temps', color: AppTheme.comorBlue),
          ]),
        ])),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppTheme.comorYellow.withOpacity(0.1), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.comorYellow.withOpacity(0.3))),
          child: Row(children: [const Text('🎁', style: TextStyle(fontSize: 22)), const SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Récompenses', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)), Text('+${widget.xp} XP  •  +${widget.coins} pièces', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 13))])])),
        const SizedBox(height: 24),
        BlueButton(label: 'Rejouer', onTap: () => Navigator.pop(context)),
        const SizedBox(height: 10),
        TextButton(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainShell()), (_) => false), child: const Text('Accueil', style: TextStyle(color: AppTheme.textMuted))),
      ]))),
    ]));
  }
}
class _Stat extends StatelessWidget {
  final String icon, val, label; final Color color;
  const _Stat({required this.icon, required this.val, required this.label, required this.color});
  @override Widget build(BuildContext context) => Column(children: [Text(icon, style: const TextStyle(fontSize: 20)), const SizedBox(height: 5), Text(val, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10))]);
}

// ─── DAILY CHALLENGE ─────────────────────────────────────────────
class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});
  @override Widget build(BuildContext context) {
    final dp = context.watch<GameProvider>().dailyProgress;
    final streak = context.watch<GameProvider>().dailyStreak;
    return Scaffold(backgroundColor: AppTheme.bgPrimary, appBar: AppBar(title: const Text('Défi quotidien'), leading: const AppBackButton(), automaticallyImplyLeading: false),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
        Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: LinearGradient(colors: [AppTheme.comorBlue.withOpacity(0.4), AppTheme.bgCard], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(22)),
          child: Column(children: [
            const Text('📅', style: TextStyle(fontSize: 48)),
            const Text('Défi du jour', style: TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Réponds à 10 questions et gagne des récompenses !', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            const SizedBox(height: 12),
            Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(20)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.timer_outlined, color: AppTheme.comorYellow, size: 15), SizedBox(width: 5), Text('23h 45m restantes', style: TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold, fontSize: 12))])),
          ])),
        const SizedBox(height: 16),
        AppCard(child: Column(children: [
          Row(children: [const Text('Progression', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)), const Spacer(), Text('$dp/10', style: const TextStyle(color: AppTheme.comorGreen, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8), XpBar(xp: dp, xpMax: 10, height: 10),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _SCard(label: 'Série actuelle', val: '$streak jours', icon: '🔥', color: AppTheme.accentOrange)),
            const SizedBox(width: 12),
            Expanded(child: _SCard(label: 'Meilleure série', val: '12 jours', icon: '🏆', color: AppTheme.comorYellow)),
          ]),
        ])),
        const SizedBox(height: 16),
        AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Récompenses', style: TextStyle(color: AppTheme.comorGreen, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: const [
            _RCard(icon: '⭐', label: 'XP', val: '200 XP'),
            _RCard(icon: '🪙', label: 'Pièces', val: '150'),
            _RCard(icon: '🛡️', label: 'Badge', val: 'Assidu'),
          ]),
        ])),
        const SizedBox(height: 20),
        BlueButton(label: 'Commencer le défi', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(mode: 'daily')))),
      ])));
  }
}
class _SCard extends StatelessWidget {
  final String label, val, icon; final Color color;
  const _SCard({required this.label, required this.val, required this.icon, required this.color});
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(12)),
    child: Row(children: [Text(icon, style: const TextStyle(fontSize: 18)), const SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)), Text(val, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13))])]));
}
class _RCard extends StatelessWidget {
  final String icon, label, val;
  const _RCard({required this.icon, required this.label, required this.val});
  @override Widget build(BuildContext context) => Column(children: [Text(icon, style: const TextStyle(fontSize: 30)), const SizedBox(height: 5), Text(val, style: const TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11))]);
}
