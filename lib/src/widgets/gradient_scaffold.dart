import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// class GradientScaffold extends StatelessWidget {
//   final String title;
//   final DifficultyTheme theme;
//   final List<Widget>? actions;
//   final Widget child;
//
//   const GradientScaffold({
//     super.key,
//     required this.title,
//     required this.theme,
//     this.actions,
//     required this.child,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final isDark = theme == DifficultyTheme.expert || theme == DifficultyTheme.hard;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//         actions: actions,
//         backgroundColor: Colors.transparent,
//         foregroundColor: isDark ? Colors.white : null,
//       ),
//       extendBodyBehindAppBar: true,
//       body: Container(
//         decoration: BoxDecoration(color: theme.bg),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: child,
//           ),
//         ),
//       ),
//     );
//   }
// }
