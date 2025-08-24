import 'package:flutter/material.dart';
import 'package:start_quiz/widget/summary_item.dart';

class QuestionsSummary extends StatelessWidget {
  final List<Map<String, Object>> summaryData;
  const QuestionsSummary({required this.summaryData, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: SingleChildScrollView(
        child: SummaryItem(summaryData: summaryData),
      ),
    );
  }
}
