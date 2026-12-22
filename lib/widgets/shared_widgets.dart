import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final VoidCallback? onTap;
  final Border? border;
  const AppCard({super.key, required this.child, this.padding, this.color, this.onTap, this.border});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color ?? AppTheme.bgCard, borderRadius: BorderRadius.circular(16), border: border),
      child: child,
    ),
  );
}

class XpBar extends StatelessWidget {
  final int xp, xpMax;
  final double height;
  const XpBar({super.key, required this.xp, required this.xpMax, this.height = 8});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(height),
    child: LinearProgressIndicator(
      value: xpMax == 0 ? 0 : (xp / xpMax).clamp(0.0, 1.0),
      minHeight: height,
      backgroundColor: AppTheme.divider,
      valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.comorYellow),
    ),
  );
}

class AvatarWidget extends StatelessWidget {
  final String index;
  final double size;
  final bool showBorder;
  const AvatarWidget({super.key, required this.index, this.size = 44, this.showBorder = false});
  static const _emojis = ['😊','👨','👩','🧑','👦','👧','🧔','👱','🧓','👴'];

  @override
  Widget build(BuildContext context) {
    final e = _emojis[(int.tryParse(index) ?? 0) % _emojis.length];
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.bgLight,
          border: showBorder ? Border.all(color: AppTheme.comorYellow, width: 2.5) : null),
      child: Center(child: Text(e, style: TextStyle(fontSize: size * 0.48))),
    );
  }
}

class CoinChip extends StatelessWidget {
  final int amount;
  const CoinChip({super.key, required this.amount});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    const Text('🪙', style: TextStyle(fontSize: 15)),
    const SizedBox(width: 4),
    Text('$amount', style: const TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold, fontSize: 14)),
  ]);
}

class XpChip extends StatelessWidget {
  final int amount;
  const XpChip({super.key, required this.amount});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: AppTheme.comorYellow.withOpacity(0.15), borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.comorYellow.withOpacity(0.4))),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      const Text('⭐', style: TextStyle(fontSize: 11)),
      const SizedBox(width: 4),
      Text('$amount XP', style: const TextStyle(color: AppTheme.comorYellow, fontWeight: FontWeight.bold, fontSize: 12)),
    ]),
  );
}

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => Navigator.pop(context),
    child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.arrow_back_ios_new, color: AppTheme.textPrimary, size: 16)),
  );
}

class BlueButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool loading;
  final Color? color;
  final IconData? icon;
  const BlueButton({super.key, required this.label, required this.onTap, this.loading = false, this.color, this.icon});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity, height: 52,
    child: ElevatedButton(
      onPressed: loading ? null : onTap,
      style: ElevatedButton.styleFrom(backgroundColor: color ?? AppTheme.comorBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      child: loading
          ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
              Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
            ]),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle({super.key, required this.title, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Row(children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
    const Spacer(),
    if (action != null) GestureDetector(onTap: onAction, child: Text(action!, style: const TextStyle(color: AppTheme.accentBlue, fontSize: 13))),
  ]);
}

class DifficultyBadge extends StatelessWidget {
  final String difficulty;
  const DifficultyBadge({super.key, required this.difficulty});
  static const _cfg = {
    'debutant': {'label':'Débutant','color':0xFF009A44},
    'confirme': {'label':'Confirmé','color':0xFFFCD116},
    'expert':   {'label':'Expert',  'color':0xFFCE1126},
    'maitre':   {'label':'Maître',  'color':0xFF9C27B0},
  };
  @override
  Widget build(BuildContext context) {
    final c = _cfg[difficulty] ?? _cfg['debutant']!;
    final col = Color(c['color'] as int);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(color: col.withOpacity(0.2), borderRadius: BorderRadius.circular(20), border: Border.all(color: col.withOpacity(0.6))),
      child: Text(c['label'] as String, style: TextStyle(color: col, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

class LevelBadge extends StatelessWidget {
  final int level;
  const LevelBadge({super.key, required this.level});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(7)),
    child: Text('Nv.$level', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11, fontWeight: FontWeight.w600)),
  );
}

class FlagStripe extends StatelessWidget {
  const FlagStripe({super.key});
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Container(height: 3, color: AppTheme.comorGreen)),
    Expanded(child: Container(height: 3, color: AppTheme.comorYellow)),
    Expanded(child: Container(height: 3, color: AppTheme.comorRed)),
    Expanded(child: Container(height: 3, color: AppTheme.comorBlue)),
  ]);
}
