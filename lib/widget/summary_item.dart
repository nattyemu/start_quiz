import 'package:flutter/material.dart';

class SummaryItem extends StatelessWidget {
  final List<Map<String, Object>> summaryData;
  const SummaryItem({super.key, required this.summaryData});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: summaryData.map((item) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 20),
              width: 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: item['correct'].toString() == 'true'
                    ? const Color.fromARGB(215, 126, 200, 232)
                    : const Color.fromARGB(191, 230, 137, 131),
              ),
              child: Center(
                child: Text(
                  (((item['question_index']) as int) + 1).toString(),
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (item['question']).toString(),
                    style: const TextStyle(
                      color: Color.fromARGB(235, 255, 255, 255),
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 6),
                  item['correct'].toString() == 'true'
                      ? Text(
                          (item['user_answer']).toString(),
                          style: const TextStyle(
                            color: Color.fromARGB(255, 6, 8, 52),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.justify,
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User: ${item['user_answer']}',
                              style: const TextStyle(
                                color: Color.fromARGB(255, 6, 8, 52),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                            Text(
                              'Correct: ${item['corrent_answer']}', // 👈 typo fixed below
                              style: const TextStyle(
                                color: Color.fromARGB(215, 126, 200, 232),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
