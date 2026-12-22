part of 'screens_impl.dart';

// ─── HOME ─────────────────────────────────────────────────────────
class _HomeScreenImpl extends StatelessWidget {
  const _HomeScreenImpl();

  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    final dp = context.watch<GameProvider>().dailyProgress;
    if (user == null) return const SizedBox();
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Header
      Row(children: [
        AvatarWidget(index: user.avatarIndex, size: 48, showBorder: true),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Bonjour,', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
          Text(user.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 17, fontWeight: FontWeight.bold)),
        ]),
        const Spacer(),
        Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(20)), child: CoinChip(amount: user.coins)),
        const SizedBox(width: 8),
        GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MessagesScreen())),
          child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.message_outlined, color: AppTheme.textSecondary, size: 22))),
        const SizedBox(width: 8),
        GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.notifications_outlined, color: AppTheme.textSecondary, size: 22))),
      ]),
      const SizedBox(height: 16),
      // XP card
      AppCard(child: Column(children: [
        Row(children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: AppTheme.comorBlue.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
              child: Text('Niveau ${user.level}', style: const TextStyle(color: AppTheme.comorBlue, fontWeight: FontWeight.bold, fontSize: 12))),
          const Spacer(),
          XpChip(amount: user.xp),
          Text(' / ${user.xpMax} XP', style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ]),
        const SizedBox(height: 10),
        XpBar(xp: user.xp, xpMax: user.xpMax, height: 10),
      ])),
      const SizedBox(height: 18),
      // Daily
      AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('Défis du jour', style: TextStyle(color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.bold)),
          const Spacer(),
          GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyChallengeScreen())), child: const Icon(Icons.arrow_forward_ios, size: 13, color: AppTheme.textMuted)),
        ]),
        const SizedBox(height: 14),
        _ChalRow(label: 'Réponds à 10 questions', current: dp, total: 10),
        const SizedBox(height: 10),
        _ChalRow(label: 'Gagne 3 duels', current: 1, total: 3),
        const SizedBox(height: 14),
        BlueButton(label: 'Jouer maintenant', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ModeSelectionScreen()))),
      ])),
      const SizedBox(height: 18),
      SectionTitle(title: 'Jouer', action: 'Voir tout', onAction: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ModeSelectionScreen()))),
      const SizedBox(height: 12),
      GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.7, children: [
        _PlayBtn(emoji: '👤', label: 'Solo',           color: AppTheme.comorGreen,  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(mode: 'solo')))),
        _PlayBtn(emoji: '⚔️', label: 'Duel',           color: AppTheme.comorBlue,   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DuelLobbyScreen()))),
        _PlayBtn(emoji: '📅', label: 'Défi quotidien', color: AppTheme.accentOrange, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyChallengeScreen()))),
        _PlayBtn(emoji: '🔥', label: 'Série & Combo',  color: AppTheme.comorRed,    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(mode: 'serie')))),
      ]),
      const SizedBox(height: 18),
      // Stats
      Row(children: [
        Expanded(child: _StatCard(label: 'Victoires', value: '${user.victories}', icon: '🏆')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Série max', value: '${user.maxSerie}🔥', icon: '⚡')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Précision', value: '${(user.accuracy * 100).toStringAsFixed(0)}%', icon: '🎯')),
      ]),
    ]))));
  }
}

class _ChalRow extends StatelessWidget {
  final String label; final int current, total;
  const _ChalRow({required this.label, required this.current, required this.total});
  @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [
      Expanded(child: Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13))),
      Text('$current/$total', style: const TextStyle(color: AppTheme.comorGreen, fontWeight: FontWeight.bold, fontSize: 13)),
    ]),
    const SizedBox(height: 5),
    ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: current / total, minHeight: 6, backgroundColor: AppTheme.divider, valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.comorGreen))),
  ]);
}

class _PlayBtn extends StatelessWidget {
  final String emoji, label; final Color color; final VoidCallback onTap;
  const _PlayBtn({required this.emoji, required this.label, required this.color, required this.onTap});
  @override Widget build(BuildContext context) => GestureDetector(onTap: onTap, child: Container(
    decoration: BoxDecoration(color: color.withOpacity(0.13), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.3))),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(emoji, style: const TextStyle(fontSize: 26)),
      const SizedBox(height: 5),
      Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13), textAlign: TextAlign.center),
    ]),
  ));
}

class _StatCard extends StatelessWidget {
  final String label, value, icon;
  const _StatCard({required this.label, required this.value, required this.icon});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)),
    child: Column(children: [
      Text(icon, style: const TextStyle(fontSize: 18)),
      const SizedBox(height: 5),
      Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
      Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
    ]),
  );
}

// ─── PLAY MENU ────────────────────────────────────────────────────
class _PlayMenuImpl extends StatelessWidget {
  const _PlayMenuImpl();
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Jouer', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
    const SizedBox(height: 6),
    const Text('Choisis ton mode de jeu', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
    const SizedBox(height: 20),
    _ModeCard(icon:'👤', title:'Mode Solo',        desc:'Réponds aux questions et améliore ton score',     color:AppTheme.comorGreen,  feats:const['Questions chronométrées','Différents niveaux','Gagne des récompenses'],   onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ModeSelectionScreen()))),
    const SizedBox(height: 14),
    _ModeCard(icon:'⚔️', title:'Duel en ligne',    desc:'Affronte un joueur en temps réel',                color:AppTheme.comorBlue,   feats:const['Match en temps réel','Classement en jeu','XP bonus'],                      onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const DuelLobbyScreen()))),
    const SizedBox(height: 14),
    _ModeCard(icon:'📅', title:'Défi quotidien',   desc:'Un nouveau défi chaque jour avec récompenses',    color:AppTheme.accentOrange,feats:const['Nouvelles questions','Récompenses spéciales','Classement quotidien'],         onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const DailyChallengeScreen()))),
    const SizedBox(height: 14),
    _ModeCard(icon:'🔥', title:'Série & Combo',    desc:'Réponds correctement plusieurs fois de suite',    color:AppTheme.comorRed,    feats:const['Gagne des bonus','Augmente ton score','Débloque des badges'],                onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const QuizScreen(mode:'serie')))),
    const SizedBox(height: 14),
    _ModeCard(icon:'📚', title:'Catégories', desc:'Choisir une catégorie de questions', color:AppTheme.comorGreen, feats:const['Histoire','Géographie','Culture','Institutions','Économie'], onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const CategoriesScreen()))),
    const SizedBox(height: 14),
    _ModeCard(icon:'🎯', title:'Niveaux', desc:'Choisir ton niveau de difficulté', color:AppTheme.comorBlue, feats:const['Débutant','Confirmé','Expert','Maître'], onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const LevelsScreen()))),
    const SizedBox(height: 14),
    _ModeCard(icon:'🏆', title:'Tournois',         desc:'Compétitions spéciales avec gros lots',           color:AppTheme.comorYellow, feats:const['Tournois hebdomadaires','Prix exclusifs','Classement national'],             onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const TournoiScreen()))),
  ]))));
}

class _ModeCard extends StatelessWidget {
  final String icon, title, desc; final Color color; final List<String> feats; final VoidCallback onTap;
  const _ModeCard({required this.icon, required this.title, required this.desc, required this.color, required this.feats, required this.onTap});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(0.3))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle), child: Center(child: Text(icon, style: const TextStyle(fontSize: 26)))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 3),
          Text(desc, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.4)),
        ])),
      ]),
      const SizedBox(height: 12),
      ...feats.map((f) => Padding(padding: const EdgeInsets.only(bottom: 4), child: Row(children: [
        Icon(Icons.check_circle, size: 14, color: color),
        const SizedBox(width: 7),
        Text(f, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
      ]))),
      const SizedBox(height: 12),
      SizedBox(width: double.infinity, height: 42, child: ElevatedButton(onPressed: onTap,
        style: ElevatedButton.styleFrom(backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        child: const Text('Commencer', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
    ]),
  );
}

// ─── LEADERBOARD ─────────────────────────────────────────────────
class _LeaderboardImpl extends StatefulWidget {
  const _LeaderboardImpl();
  @override State<_LeaderboardImpl> createState() => _LeadState();
}
class _LeadState extends State<_LeaderboardImpl> with SingleTickerProviderStateMixin {
  late TabController _tab;
  @override void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }
  @override void dispose() { _tab.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) {
    final entries = QuizData.leaderboard;
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(20,16,20,0), child: Column(children: [
        const Text('Classement', style: TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        Container(decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)), child: TabBar(controller: _tab,
          indicator: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(10)),
          indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent,
          tabs: const [Tab(text:'Global'),Tab(text:'Amis'),Tab(text:'Pays')],
          labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13), unselectedLabelColor: AppTheme.textMuted)),
      ])),
      Expanded(child: TabBarView(controller: _tab, children: [
        _LeadList(entries: entries),
        _LeadList(entries: entries.take(5).toList()),
        _LeadList(entries: entries.take(4).toList()),
      ])),
    ])));
  }
}
class _LeadList extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  const _LeadList({required this.entries});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    if (entries.length >= 3) _Podium(entries: entries),
    const SizedBox(height: 16),
    ...entries.skip(3).map((e) => _LeadRow(e: e)),
  ]);
}
class _Podium extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  const _Podium({required this.entries});
  @override Widget build(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
    Expanded(child: _PodCard(e: entries[1], h: 110)),
    const SizedBox(width: 8),
    Expanded(child: _PodCard(e: entries[0], h: 140)),
    const SizedBox(width: 8),
    Expanded(child: _PodCard(e: entries[2], h: 90)),
  ]);
}
class _PodCard extends StatelessWidget {
  final LeaderboardEntry e; final double h;
  const _PodCard({required this.e, required this.h});
  Color get col => e.rank==1?AppTheme.comorYellow:e.rank==2?const Color(0xFFC0C0C0):const Color(0xFFCD7F32);
  @override Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
    if (e.rank == 1) const Text('👑', style: TextStyle(fontSize: 20)),
    AvatarWidget(index: e.avatarIndex, size: 40, showBorder: e.isCurrentUser),
    const SizedBox(height: 4),
    Text(e.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
    Text('${e.xp} XP', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 10)),
    const SizedBox(height: 4),
    Container(height: h, decoration: BoxDecoration(color: col.withOpacity(0.15), borderRadius: const BorderRadius.vertical(top: Radius.circular(10)), border: Border.all(color: col.withOpacity(0.5))),
        child: Center(child: Text('${e.rank}', style: TextStyle(color: col, fontSize: 22, fontWeight: FontWeight.w900)))),
  ]);
}
class _LeadRow extends StatelessWidget {
  final LeaderboardEntry e;
  const _LeadRow({required this.e});
  @override Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: e.isCurrentUser ? AppTheme.comorBlue.withOpacity(0.1) : AppTheme.bgCard, borderRadius: BorderRadius.circular(14),
        border: e.isCurrentUser ? Border.all(color: AppTheme.comorBlue.withOpacity(0.4)) : null),
    child: Row(children: [
      SizedBox(width: 26, child: Text('${e.rank}', style: const TextStyle(color: AppTheme.textMuted, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
      const SizedBox(width: 10),
      AvatarWidget(index: e.avatarIndex, size: 38),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(e.username, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
        LevelBadge(level: e.level),
      ])),
      XpChip(amount: e.xp),
    ]),
  );
}

// ─── PROFILE ─────────────────────────────────────────────────────
class _ProfileImpl extends StatelessWidget {
  const _ProfileImpl();
  @override Widget build(BuildContext context) {
    final user = context.watch<GameProvider>().currentUser;
    if (user == null) return const SizedBox();
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
      Row(children: [
        const Text('Profil', style: TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
        const Spacer(),
        IconButton(icon: const Icon(Icons.edit_outlined, color: AppTheme.textMuted), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AvatarScreen()))),
      ]),
      const SizedBox(height: 14),
      AvatarWidget(index: user.avatarIndex, size: 80, showBorder: true),
      const SizedBox(height: 10),
      Text(user.username, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
      Text('Expert niveau ${user.level}', style: const TextStyle(color: AppTheme.comorYellow, fontSize: 13)),
      const SizedBox(height: 14),
      AppCard(child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [XpChip(amount: user.xp), Text('${user.xpMax} XP', style: const TextStyle(color: AppTheme.textMuted, fontSize: 12))]),
        const SizedBox(height: 8),
        XpBar(xp: user.xp, xpMax: user.xpMax, height: 10),
      ])),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(child: _PChip(label: 'Victoires', val: '${user.victories}', icon: '🏆')),
        const SizedBox(width: 10),
        Expanded(child: _PChip(label: 'Duels', val: '${user.duels}', icon: '⚔️')),
        const SizedBox(width: 10),
        Expanded(child: _PChip(label: 'Série max', val: '${user.maxSerie}', icon: '🔥')),
      ]),
      const SizedBox(height: 16),
      _PMenu(icon: Icons.shield_outlined,    label: 'Badges',       color: AppTheme.comorYellow, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BadgesScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.bar_chart,          label: 'Statistiques', color: AppTheme.comorBlue,   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.history,            label: 'Historique',   color: AppTheme.comorGreen,  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.emoji_events,       label: 'Succès',       color: AppTheme.accentOrange, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AchievementsScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.storefront,         label: 'Boutique',           color: AppTheme.comorRed,      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.people_outline,     label: 'Amis',               color: AppTheme.comorBlue,     onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FriendsScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.calendar_today,     label: 'Récompense du jour', color: AppTheme.comorGreen,    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyRewardScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.casino_outlined,    label: 'Roue de la chance',  color: AppTheme.comorYellow,   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WheelScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.workspace_premium,  label: 'Saison',             color: AppTheme.accentOrange,  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SeasonalRewardsScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.military_tech,      label: 'Hall des champions', color: AppTheme.comorYellow,   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HallOfFameScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.tune,               label: 'Personnaliser',      color: AppTheme.comorBlue,     onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileCustomScreen()))),
      const SizedBox(height: 10),
      _PMenu(icon: Icons.settings_outlined,  label: 'Paramètres',   color: AppTheme.textSecondary,onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()))),
    ]))));
  }
}
class _PChip extends StatelessWidget {
  final String label, val, icon;
  const _PChip({required this.label, required this.val, required this.icon});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)),
    child: Column(children: [Text(icon, style: const TextStyle(fontSize: 18)), const SizedBox(height: 5), Text(val, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)), Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10))]),
  );
}
class _PMenu extends StatelessWidget {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const _PMenu({required this.icon, required this.label, required this.color, required this.onTap});
  @override Widget build(BuildContext context) => GestureDetector(onTap: onTap, child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)),
    child: Row(children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 20)),
      const SizedBox(width: 14),
      Text(label, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w500)),
      const Spacer(),
      const Icon(Icons.arrow_forward_ios, size: 13, color: AppTheme.textMuted),
    ]),
  ));
}
