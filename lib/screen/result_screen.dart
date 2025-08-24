import 'package:flutter/material.dart';
import 'package:start_quiz/data/question.dart';
import 'package:start_quiz/widget/questions_summary.dart';

class ResultScreen extends StatelessWidget {
  final List<String> choosenAnswers;
  final void Function() restart;
  const ResultScreen({
    super.key,
    required this.choosenAnswers,
    required this.restart,
  });
  // we used get keyword in order to set the funtion or method as variable name for invoke
  // let say summaryData() to invoke summaryData() and if we use  get summaryData to invoke summaryData
  List<Map<String, Object>> get summaryData {
    List<Map<String, Object>>? summary = [];
    for (var i = 0; i < question.length; i++) {
      if (choosenAnswers.isEmpty) {
        return summary;
      }
      summary.add({
        'question_index': i,
        'question': question[i].text,
        'corrent_answer': question[i].answer[0],
        'user_answer': choosenAnswers[i],
        'correct': question[i].answer[0] == choosenAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final numTotalQuestion = question.length;
    final numCorrectAnswer = summaryData
        .where((data) => data['corrent_answer'] == data['user_answer'])
        .length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectAnswer out of $numTotalQuestion questions correctly!',
              style: const TextStyle(color: Colors.white, fontSize: 17),
            ),
            const SizedBox(height: 30),
            QuestionsSummary(summaryData: summaryData),
            const SizedBox(height: 20),
            TextButton.icon(
              onPressed: () {
                restart();
              },
              icon: const Icon(Icons.refresh, color: Colors.white, size: 18),
              label: const Text(
                'Restart Quiz',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
