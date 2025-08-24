class QuizQuestion {
  const QuizQuestion(this.text, this.answer);
  final String text;
  final List<String> answer;

  List<String> getSheffledAnswers() {
    // copy the answer first to prevent the orginal answer
    var sheffledAnswer = List.of(answer);
    sheffledAnswer.shuffle();
    return sheffledAnswer;
  }
}
