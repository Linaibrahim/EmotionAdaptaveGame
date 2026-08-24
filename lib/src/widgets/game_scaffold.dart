import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'animated_shapes_bg.dart';

class GameScaffold extends StatelessWidget {
  final DifficultyTheme theme;
  final String title;
  final Widget child;
  final List<Widget>? actions;

  /// optional stage accent (icon + color)
  final StageAccent? stageAccent;

  const GameScaffold({
    super.key,
    required this.theme,
    required this.title,
    required this.child,
    this.actions,
    this.stageAccent,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(decoration: BoxDecoration(gradient: theme.bg)),
          if (stageAccent != null) AnimatedShapesBackground(accent: stageAccent!.accent),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      if (stageAccent != null) ...[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: stageAccent!.accent.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: stageAccent!.accent.withOpacity(0.35)),
                          ),
                          child: Icon(stageAccent!.icon, color: theme.textOnBg, size: 20),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            color: theme.textOnBg,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      if (actions != null) ...actions!,
                    ],
                  ),
                  const SizedBox(height: 14),
                  Expanded(child: child),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
