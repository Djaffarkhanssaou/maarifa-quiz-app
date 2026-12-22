import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../data/game_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashState();
}
class _SplashState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logo, _text;
  late Animation<double> _scale, _opacity;
  @override void initState() {
    super.initState();
    _logo = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _text = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _scale = CurvedAnimation(parent: _logo, curve: Curves.elasticOut);
    _opacity = Tween<double>(begin: 0, end: 1).animate(_text);
    _logo.forward().then((_) => _text.forward());
  }
  @override void dispose() { _logo.dispose(); _text.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgPrimary,
    body: SafeArea(child: Column(children: [
      const FlagStripe(),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        ScaleTransition(scale: _scale, child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.bgCard, border: Border.all(color: AppTheme.comorBlue, width: 3)), child: const Center(child: Text('📖', style: TextStyle(fontSize: 52))))),
        const SizedBox(height: 28),
        FadeTransition(opacity: _opacity, child: Column(children: [
          const Text('Maarifa', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: AppTheme.textPrimary, letterSpacing: 2)),
          Container(margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            decoration: BoxDecoration(border: Border.all(color: AppTheme.comorYellow.withOpacity(0.6)), borderRadius: BorderRadius.circular(20)),
            child: const Text('QUIZ', style: TextStyle(fontSize: 13, color: AppTheme.comorYellow, letterSpacing: 4, fontWeight: FontWeight.w700))),
          const SizedBox(height: 10),
          const Text('Apprends les Comores en jouant', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
        ])),
        const SizedBox(height: 40),
        FadeTransition(opacity: _opacity, child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: const [
          _Feat(icon: '📜', label: 'Histoire'), _Feat(icon: '🗺️', label: 'Géographie'),
          _Feat(icon: '🎭', label: 'Culture'),  _Feat(icon: '⚔️', label: 'Duels'),
        ])),
      ])),
      Padding(padding: const EdgeInsets.fromLTRB(24,0,24,32), child: FadeTransition(opacity: _opacity, child: Column(children: [
        BlueButton(label: 'Se connecter', onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen(login: true)))),
        const SizedBox(height: 12),
        OutlinedButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen(login: false))),
          style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 52), side: const BorderSide(color: AppTheme.comorGreen), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          child: const Text('Créer un compte', style: TextStyle(color: AppTheme.comorGreen, fontWeight: FontWeight.w600, fontSize: 15))),
        const SizedBox(height: 14),
        GestureDetector(onTap: () async { await context.read<GameProvider>().guest(); if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell())); },
          child: const Text('Continuer sans compte', style: TextStyle(color: AppTheme.textMuted, fontSize: 13, decoration: TextDecoration.underline))),
      ]))),
      const FlagStripe(),
    ])),
  );
}
class _Feat extends StatelessWidget {
  final String icon, label;
  const _Feat({required this.icon, required this.label});
  @override Widget build(BuildContext context) => Column(children: [
    Container(width: 50, height: 50, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)), child: Center(child: Text(icon, style: const TextStyle(fontSize: 22)))),
    const SizedBox(height: 6),
    Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
  ]);
}

class AuthScreen extends StatefulWidget {
  final bool login;
  const AuthScreen({super.key, required this.login});
  @override State<AuthScreen> createState() => _AuthState();
}
class _AuthState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _u = TextEditingController(), _p = TextEditingController(), _n = TextEditingController(), _e = TextEditingController(), _c = TextEditingController();
  bool _obs = true, _load = false, _terms = false;
  @override void initState() { super.initState(); _tab = TabController(length: 2, vsync: this, initialIndex: widget.login ? 0 : 1); }
  @override void dispose() { _tab.dispose(); super.dispose(); }
  void _go() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
  Future<void> _login() async { if (_u.text.isEmpty) return; setState(()=>_load=true); await context.read<GameProvider>().login(_u.text); if (mounted) _go(); }
  Future<void> _register() async {
    if (!_terms) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Acceptez les conditions'))); return; }
    if (_p.text != _c.text) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mots de passe différents'))); return; }
    setState(()=>_load=true); await context.read<GameProvider>().register(_n.text.isEmpty ? _e.text : _n.text); if (mounted) _go();
  }
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [
    const FlagStripe(), const SizedBox(height: 24),
    Container(width: 72, height: 72, decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.bgCard, border: Border.all(color: AppTheme.comorBlue, width: 2)), child: const Center(child: Text('📖', style: TextStyle(fontSize: 36)))),
    const SizedBox(height: 10),
    const Text('Maarifa Quiz', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
    const Text('Connecte-toi pour continuer', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
    const SizedBox(height: 24),
    Container(decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
      child: TabBar(controller: _tab, indicator: BoxDecoration(color: AppTheme.comorBlue, borderRadius: BorderRadius.circular(10)), indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent, tabs: const [Tab(text:'Connexion'),Tab(text:'Inscription')], labelStyle: const TextStyle(fontWeight: FontWeight.w600), unselectedLabelColor: AppTheme.textMuted)),
    const SizedBox(height: 24),
    SizedBox(height: 460, child: TabBarView(controller: _tab, children: [
      Column(children: [
        _F(c:_u, h:"Email ou nom d'utilisateur", i:Icons.person_outline),
        const SizedBox(height: 12),
        _F(c:_p, h:'Mot de passe', i:Icons.lock_outline, obs:_obs, tog:()=>setState(()=>_obs=!_obs)),
        Align(alignment: Alignment.centerRight, child: TextButton(onPressed:(){}, child: const Text('Mot de passe oublié ?', style: TextStyle(color: AppTheme.comorBlue, fontSize: 12)))),
        BlueButton(label:'Se connecter', onTap:_login, loading:_load),
      ]),
      Column(children: [
        _F(c:_n, h:'Nom complet', i:Icons.badge_outlined), const SizedBox(height:10),
        _F(c:_e, h:'Email', i:Icons.email_outlined), const SizedBox(height:10),
        _F(c:_p, h:'Mot de passe', i:Icons.lock_outline, obs:_obs, tog:()=>setState(()=>_obs=!_obs)), const SizedBox(height:10),
        _F(c:_c, h:'Confirmer mot de passe', i:Icons.lock_outline, obs:_obs, tog:()=>setState(()=>_obs=!_obs)), const SizedBox(height:10),
        Row(children: [Checkbox(value:_terms, onChanged:(v)=>setState(()=>_terms=v??false), activeColor:AppTheme.comorBlue, side:const BorderSide(color:AppTheme.textMuted)), const Expanded(child: Text("J'accepte les Conditions d'utilisation", style: TextStyle(color:AppTheme.textSecondary, fontSize:12)))]),
        const SizedBox(height:6),
        BlueButton(label:"S'inscrire", onTap:_register, loading:_load),
      ]),
    ])),
  ]))));
}
class _F extends StatelessWidget {
  final TextEditingController c; final String h; final IconData i; final bool obs; final VoidCallback? tog;
  const _F({required this.c, required this.h, required this.i, this.obs=false, this.tog});
  @override Widget build(BuildContext context) => Container(decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
    child: TextField(controller:c, obscureText:obs, style: const TextStyle(color:AppTheme.textPrimary),
      decoration: InputDecoration(hintText:h, hintStyle: const TextStyle(color:AppTheme.textMuted), prefixIcon:Icon(i, color:AppTheme.textMuted, size:20),
        suffixIcon: tog!=null ? IconButton(icon:Icon(obs?Icons.visibility_off:Icons.visibility, color:AppTheme.textMuted, size:18), onPressed:tog):null,
        border:InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal:16, vertical:14))));
}

class MainShell extends StatefulWidget {
  final int tab;
  const MainShell({super.key, this.tab = 0});
  @override State<MainShell> createState() => _ShellState();
}
class _ShellState extends State<MainShell> {
  late int _idx;
  @override void initState() { super.initState(); _idx = widget.tab; }
  @override Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _idx, children: const [_HomeScreenImpl(), _PlayMenuImpl(), _AcademyHomeImpl(), _LeaderboardImpl(), _ProfileImpl()]),
    bottomNavigationBar: Container(
      decoration: const BoxDecoration(color: AppTheme.bgCard, border: Border(top: BorderSide(color: AppTheme.divider, width: 0.5))),
      child: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _N(icon:Icons.home_rounded,   label:'Accueil',    active:_idx==0, onTap:()=>setState(()=>_idx=0)),
        _N(icon:Icons.sports_esports, label:'Jouer',      active:_idx==1, onTap:()=>setState(()=>_idx=1)),
        _N(icon:Icons.school_rounded, label:'Académie',   active:_idx==2, onTap:()=>setState(()=>_idx=2)),
        _N(icon:Icons.leaderboard,    label:'Classement', active:_idx==3, onTap:()=>setState(()=>_idx=3)),
        _N(icon:Icons.person_rounded, label:'Profil',     active:_idx==4, onTap:()=>setState(()=>_idx=4)),
      ]))),
    ),
  );
}
class _N extends StatelessWidget {
  final IconData icon; final String label; final bool active; final VoidCallback onTap;
  const _N({required this.icon, required this.label, required this.active, required this.onTap});
  @override Widget build(BuildContext context) => GestureDetector(onTap: onTap, child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppTheme.comorBlue : AppTheme.textMuted, size: 24),
    const SizedBox(height: 3),
    Text(label, style: TextStyle(fontSize: 10, color: active ? AppTheme.comorBlue : AppTheme.textMuted, fontWeight: active ? FontWeight.w600 : FontWeight.normal)),
  ]));
}
