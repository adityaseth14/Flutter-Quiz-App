class QuizQuestions {
  const QuizQuestions(this.text, this.answers);
  final String text;
  final List<String> answers;
  List<String> getShuffledAnswers() {
    final shuffledList = List.of(
      answers,
    ); //.of creates a copy of the list and .shuffle shuffles the copy
    shuffledList.shuffle();
    return shuffledList;
  }
}

