part of 'screens_impl.dart';

// ─── ACADEMY HOME ─────────────────────────────────────────────────
class _AcademyHomeImpl extends StatelessWidget {
  const _AcademyHomeImpl();

  @override Widget build(BuildContext context) {
    final completed = context.watch<GameProvider>().completedLessons;
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('Académie', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
          Text('Apprends avant de jouer, deviens expert !', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
        ]),
        const Spacer(),
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.search, color: AppTheme.textSecondary, size: 22)),
      ]),
      const SizedBox(height: 20),
      // Continue learning
      AppCard(color: AppTheme.bgLight, child: Row(children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(color: AppTheme.comorBlue.withOpacity(0.2), borderRadius: BorderRadius.circular(12)), child: const Center(child: Text('📜', style: TextStyle(fontSize: 24)))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Continue ton apprentissage', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
          const Text("L'indépendance des Comores", style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          const SizedBox(height: 6),
          ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: 0.6, minHeight: 5, backgroundColor: AppTheme.divider, valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.comorBlue))),
          const Text('Leçon 3/8', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ])),
        const SizedBox(width: 10),
        ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CoursScreen(courseId: 'hist'))),
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), minimumSize: Size.zero),
          child: const Text('Continuer', style: TextStyle(color: Colors.white, fontSize: 12))),
      ])),
      const SizedBox(height: 20),
      const Text("Domaines d'apprentissage", style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      GridView.count(crossAxisCount: 3, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.9, children: QuizData.academyCourses.map((c) {
        final color = Color(c.color);
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CoursScreen(courseId: c.id))),
          child: Container(
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.3))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(c.icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 6),
              Text(c.name, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text('${c.lessonCount} leçons', style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
              const SizedBox(height: 4),
              ClipRRect(borderRadius: BorderRadius.circular(3), child: LinearProgressIndicator(value: c.completedCount / c.lessonCount, minHeight: 4, backgroundColor: AppTheme.divider, valueColor: AlwaysStoppedAnimation<Color>(color))),
            ]),
          ),
        );
      }).toList()),
      const SizedBox(height: 20),
      const Text('Catégories futures', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: _FutureCard(icon: '⚽', label: 'Sport comorien', color: AppTheme.comorGreen)),
        const SizedBox(width: 10),
        Expanded(child: _FutureCard(icon: '🗣️', label: 'Langues comoriennes', color: AppTheme.comorBlue)),
        const SizedBox(width: 10),
        Expanded(child: _FutureCard(icon: '🌿', label: 'Faune & Flore', color: AppTheme.comorRed)),
      ]),
    ]))));
  }
}

class _FutureCard extends StatelessWidget {
  final String icon, label; final Color color;
  const _FutureCard({required this.icon, required this.label, required this.color});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.divider)),
    child: Column(children: [
      Text(icon, style: const TextStyle(fontSize: 22)),
      const SizedBox(height: 6),
      Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11), textAlign: TextAlign.center),
      const SizedBox(height: 6),
      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(6)), child: Text('Bientôt', style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600))),
    ]),
  );
}

// ─── COURS LIST ───────────────────────────────────────────────────
class CoursScreen extends StatelessWidget {
  final String courseId;
  const CoursScreen({super.key, required this.courseId});

  @override Widget build(BuildContext context) {
    final course = QuizData.academyCourses.firstWhere((c) => c.id == courseId, orElse: () => QuizData.academyCourses.first);
    final lessons = QuizData.lessons.where((l) => l['category'] == courseId).toList();
    final color = Color(course.color);
    final completed = context.watch<GameProvider>().completedLessons;
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.all(20), child: Row(children: [
        const AppBackButton(),
        const SizedBox(width: 14),
        Text(course.name, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        const Spacer(),
        IconButton(icon: const Icon(Icons.bookmark_border, color: AppTheme.textMuted), onPressed: () {}),
      ])),
      // Progress
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Progression', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
          Text('${course.completedCount}/${course.lessonCount}', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
        ]),
        const SizedBox(height: 6),
        XpBar(xp: course.completedCount, xpMax: course.lessonCount, height: 8),
      ])),
      const SizedBox(height: 16),
      Expanded(child: ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 20), itemCount: lessons.length, itemBuilder: (_, i) {
        final l = lessons[i];
        final isLocked = l['isLocked'] as bool;
        final isDone = completed.contains(l['id']) || (l['isCompleted'] as bool);
        return GestureDetector(
          onTap: isLocked ? null : () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonScreen(lesson: l))),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: isDone ? color.withOpacity(0.4) : AppTheme.divider)),
            child: Row(children: [
              Container(width: 36, height: 36, decoration: BoxDecoration(color: isLocked ? AppTheme.bgLight : (isDone ? color.withOpacity(0.2) : AppTheme.bgLight), borderRadius: BorderRadius.circular(10)),
                  child: Center(child: Text(isLocked ? '🔒' : (isDone ? '✅' : '${i + 1}'), style: const TextStyle(fontSize: 16)))),
              const SizedBox(width: 12),
              Expanded(child: Text(l['title'] as String, style: TextStyle(color: isLocked ? AppTheme.textMuted : AppTheme.textPrimary, fontWeight: FontWeight.w600, fontSize: 14))),
              if (!isLocked) Icon(Icons.arrow_forward_ios, size: 13, color: color),
            ]),
          ),
        );
      })),
    ])));
  }
}

// ─── LESSON DETAIL ────────────────────────────────────────────────
class LessonScreen extends StatelessWidget {
  final Map<String, dynamic> lesson;
  const LessonScreen({super.key, required this.lesson});

  @override Widget build(BuildContext context) {
    final kp = List<String>.from(lesson['keyPoints'] as List);
    return Scaffold(backgroundColor: AppTheme.bgPrimary, body: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.all(20), child: Row(children: [
        const AppBackButton(),
        const SizedBox(width: 14),
        Expanded(child: Text(lesson['title'] as String, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
        IconButton(icon: const Icon(Icons.bookmark_border, color: AppTheme.textMuted), onPressed: () {}),
      ])),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 160, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.comorBlue.withOpacity(0.3))),
            child: const Center(child: Text('🇰🇲', style: TextStyle(fontSize: 60)))),
        const SizedBox(height: 20),
        const Text('Résumé', style: TextStyle(color: AppTheme.comorBlue, fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14)),
            child: Text(lesson['summary'] as String, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.6))),
        const SizedBox(height: 20),
        const Text('Points clés', style: TextStyle(color: AppTheme.comorGreen, fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...kp.map((p) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 22, height: 22, margin: const EdgeInsets.only(right: 10, top: 2),
              decoration: BoxDecoration(color: AppTheme.comorGreen.withOpacity(0.2), shape: BoxShape.circle), child: const Center(child: Text('✓', style: TextStyle(color: AppTheme.comorGreen, fontSize: 11, fontWeight: FontWeight.bold)))),
          Expanded(child: Text(p, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.4))),
        ]))),
        const SizedBox(height: 24),
      ]))),
      // Bottom navigation
      Padding(padding: const EdgeInsets.all(20), child: Row(children: [
        Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48), side: const BorderSide(color: AppTheme.divider), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Précédente', style: TextStyle(color: AppTheme.textSecondary)))),
        const SizedBox(width: 12),
        Expanded(child: ElevatedButton(
          onPressed: () {
            context.read<GameProvider>().completeLesson(lesson['id'] as String);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Leçon terminée ! +50 XP'), backgroundColor: AppTheme.comorGreen));
          },
          style: ElevatedButton.styleFrom(minimumSize: const Size(0, 48), backgroundColor: AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Leçon suivante', style: TextStyle(color: Colors.white)))),
      ])),
    ])));
  }
}
