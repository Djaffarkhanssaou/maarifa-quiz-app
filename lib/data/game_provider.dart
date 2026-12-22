import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/models.dart';

class GameProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;
  List<HistoryEntry> _history = [];
  int _dailyStreak = 5;
  int _dailyProgress = 6;
  bool _dailyDone = false;
  Set<String> _completedLessons = {};

  UserModel? get currentUser => _user;
  bool get isLoggedIn => _isLoggedIn;
  List<HistoryEntry> get history => _history;
  int get dailyStreak => _dailyStreak;
  int get dailyProgress => _dailyProgress;
  bool get dailyDone => _dailyDone;
  Set<String> get completedLessons => _completedLessons;

  GameProvider() { _load(); }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final j = p.getString('user');
    if (j != null) {
      try {
        final m = json.decode(j);
        _user = UserModel(
          id: m['id'], username: m['username'], avatarIndex: m['avatarIndex'] ?? '0',
          xp: m['xp'] ?? 0, level: m['level'] ?? 1, coins: m['coins'] ?? 0,
          victories: m['victories'] ?? 0, duels: m['duels'] ?? 0,
          maxSerie: m['maxSerie'] ?? 0, currentSerie: m['currentSerie'] ?? 0,
          questionsAnswered: m['questionsAnswered'] ?? 0, correctAnswers: m['correctAnswers'] ?? 0,
          unlockedBadges: List<String>.from(m['badges'] ?? []),
        );
        _isLoggedIn = true;
        _completedLessons = Set<String>.from(m['lessons'] ?? []);
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> _save() async {
    if (_user == null) return;
    final p = await SharedPreferences.getInstance();
    await p.setString('user', json.encode({
      'id': _user!.id, 'username': _user!.username, 'avatarIndex': _user!.avatarIndex,
      'xp': _user!.xp, 'level': _user!.level, 'coins': _user!.coins,
      'victories': _user!.victories, 'duels': _user!.duels,
      'maxSerie': _user!.maxSerie, 'currentSerie': _user!.currentSerie,
      'questionsAnswered': _user!.questionsAnswered, 'correctAnswers': _user!.correctAnswers,
      'badges': _user!.unlockedBadges, 'lessons': _completedLessons.toList(),
    }));
  }

  Future<void> login(String username) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _user = UserModel(id: 'u1', username: username, xp: 2150, level: 12, coins: 2450,
        victories: 48, duels: 32, maxSerie: 15, currentSerie: 5,
        questionsAnswered: 389, correctAnswers: 280,
        unlockedBadges: ['debutant', 'connaisseur']);
    _isLoggedIn = true;
    await _save();
    notifyListeners();
  }

  Future<void> register(String username) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _user = UserModel(id: 'u_${DateTime.now().millisecondsSinceEpoch}', username: username);
    _isLoggedIn = true;
    await _save();
    notifyListeners();
  }

  Future<void> guest() async {
    _user = UserModel(id: 'guest', username: 'Visiteur', coins: 100);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null; _isLoggedIn = false;
    final p = await SharedPreferences.getInstance();
    await p.remove('user');
    notifyListeners();
  }

  void addResult(GameResult r) {
    if (_user == null) return;
    _user!.addXp(r.xpGained);
    _user!.coins += r.coinsGained;
    _user!.questionsAnswered += r.total;
    _user!.correctAnswers += r.score;
    if (r.serie > _user!.maxSerie) _user!.maxSerie = r.serie;
    _history.insert(0, HistoryEntry(mode: r.mode, category: 'Quiz', score: r.score, total: r.total, xpGained: r.xpGained, date: DateTime.now()));
    _checkBadges();
    _save();
    notifyListeners();
  }

  void completeLesson(String id) {
    _completedLessons.add(id);
    if (_user != null) { _user!.addXp(50); _user!.coins += 20; }
    _save();
    notifyListeners();
  }

  void _checkBadges() {
    if (_user == null) return;
    final q = _user!.questionsAnswered;
    for (final e in [['debutant',10],['connaisseur',100],['expert',500],['maitre',1000]]) {
      if (q >= (e[1] as int) && !_user!.unlockedBadges.contains(e[0])) {
        _user!.unlockedBadges.add(e[0] as String);
      }
    }
  }

  bool spend(int amount) {
    if (_user == null || _user!.coins < amount) return false;
    _user!.coins -= amount; _save(); notifyListeners(); return true;
  }

  void updateAvatar(String idx) {
    if (_user == null) return;
    _user!.avatarIndex = idx; _save(); notifyListeners();
  }

  void addDailyProgress() {
    _dailyProgress = (_dailyProgress + 1).clamp(0, 10);
    if (_dailyProgress >= 10) _dailyDone = true;
    notifyListeners();
  }
}
