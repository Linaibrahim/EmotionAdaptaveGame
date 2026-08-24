import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/game_controller.dart';
import '../data/stage_content.dart';
import '../i18n/strings.dart';
import 'question_screen.dart';

class StageContentScreen extends StatelessWidget {
  final int stageIndex;

  const StageContentScreen({
    super.key,
    required this.stageIndex,
  });

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);

    final content = StageContent.get(stageIndex);

    final title = s.isAr
        ? content["titleAr"]
        : content["titleEn"];

    final points = s.isAr
        ? content["pointsAr"]
        : content["pointsEn"];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: points.length,
                itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            points[i],
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: () {

                  context.read<GameController>()
                      .startStage(stageIndex);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QuestionScreen(),
                    ),
                  );
                },
                child: Text(
                  s.isAr
                      ? "ابدأ الأسئلة"
                      : "Start Questions",
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}