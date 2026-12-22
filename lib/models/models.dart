class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String category;
  final String difficulty;
  final bool isPiege;
  const Question({required this.id, required this.text, required this.options, required this.correctIndex, required this.explanation, required this.category, required this.difficulty, this.isPiege = false});
}

class UserModel {
  final String id;
  String username;
  String avatarIndex;
  int xp;
  int level;
  int coins;
  int victories;
  int duels;
  int maxSerie;
  int currentSerie;
  int questionsAnswered;
  int correctAnswers;
  List<String> unlockedBadges;
  Map<String, int> categoryProgress;

  UserModel({required this.id, required this.username, this.avatarIndex = '0', this.xp = 0, this.level = 1, this.coins = 0, this.victories = 0, this.duels = 0, this.maxSerie = 0, this.currentSerie = 0, this.questionsAnswered = 0, this.correctAnswers = 0, List<String>? unlockedBadges, Map<String, int>? categoryProgress})
      : unlockedBadges = unlockedBadges ?? [],
        categoryProgress = categoryProgress ?? {};

  int get xpMax => level * 300;
  double get accuracy => questionsAnswered == 0 ? 0 : correctAnswers / questionsAnswered;

  void addXp(int amount) {
    xp += amount;
    while (xp >= xpMax) { xp -= xpMax; level++; }
  }
}

class BadgeModel {
  final String id, name, description, icon, category;
  final int requiredCount;
  const BadgeModel({required this.id, required this.name, required this.description, required this.icon, required this.category, required this.requiredCount});
}

class GameResult {
  final int score, total, xpGained, coinsGained, serie;
  final Duration duration;
  final String mode;
  const GameResult({required this.score, required this.total, required this.xpGained, required this.coinsGained, required this.serie, required this.duration, required this.mode});
}

class DuelPlayer {
  final String id, username, avatarIndex;
  final int level, xp;
  int score;
  bool isOnline;
  DuelPlayer({required this.id, required this.username, required this.level, required this.xp, this.avatarIndex = '0', this.score = 0, this.isOnline = true});
}

class LeaderboardEntry {
  final int rank, xp, level;
  final String username, avatarIndex;
  final bool isCurrentUser;
  const LeaderboardEntry({required this.rank, required this.xp, required this.level, required this.username, this.avatarIndex = '0', this.isCurrentUser = false});
}

class HistoryEntry {
  final String mode, category;
  final int score, total, xpGained;
  final DateTime date;
  final bool isVictory;
  const HistoryEntry({required this.mode, required this.category, required this.score, required this.total, required this.xpGained, required this.date, this.isVictory = true});
}

class Lesson {
  final String id, title, category, summary;
  final List<String> keyPoints;
  final bool isCompleted;
  final bool isLocked;
  const Lesson({required this.id, required this.title, required this.category, required this.summary, required this.keyPoints, this.isCompleted = false, this.isLocked = false});
}

class AcademyCourse {
  final String id, name, icon;
  final int lessonCount;
  final int completedCount;
  final int color;
  const AcademyCourse({required this.id, required this.name, required this.icon, required this.lessonCount, required this.completedCount, required this.color});
}
