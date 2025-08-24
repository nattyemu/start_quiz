import 'package:flutter/material.dart';
import 'package:start_quiz/screen/questions_screens.dart';
import 'package:start_quiz/screen/result_screen.dart';
import 'package:start_quiz/screen/start_screen.dart';
import 'package:start_quiz/data/question.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeState = 'start-screen';

  void chooseAnswers(String answer) {
    selectedAnswers.add(answer);
    if (question.length == selectedAnswers.length) {
      setState(() {
        activeState = 'result-screen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeState = 'questions-screen';
    });
  }

  void changePage() {
    setState(() {
      activeState = 'questions-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget page = StartScreen(startQuiz: changePage);
    if (activeState == 'questions-screen') {
      page = QuestionsScreen(onSelectAnswer: chooseAnswers);
    }
    if (activeState == 'result-screen') {
      page = ResultScreen(
        choosenAnswers: selectedAnswers,
        restart: restartQuiz,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Color.fromARGB(164, 70, 4, 136),
                Color.fromARGB(189, 24, 55, 181),
              ],
            ),
          ),
          child: page,
        ),
      ),
    );
  }
}
