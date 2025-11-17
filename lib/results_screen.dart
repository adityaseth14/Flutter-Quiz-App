// import 'package:flutter/material.dart';
// import 'package:second_app/data/questions.dart';
// import 'package:second_app/questions_summary.dart';

// class ResultsScreen extends StatelessWidget {
//   const ResultsScreen({super.key, required this.chosenAnswer});
//   final List<String> chosenAnswer;
//   List<Map<String, Object>> getSummaryData() {
//     final List<Map<String, Object>> summary = [];
//     for (var i = 0; i < chosenAnswer.length; i++) {
//       summary.add({
//         'question_index': i,
//         'questions': questions[i].text,
//         'correct_answer': questions[i].answers[0],
//         'user_answer': chosenAnswer[i],
//       });
//     }
//     return summary;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final summaryData = getSummaryData();
//     final numTotalQuestions = questions.length; 
//     final numCorrectQuestions = summaryData.where((data) {
//       return data['user_answer'] == data['correct_answer'];
//     }).length;
//     return SizedBox(
//       width: double.infinity,
//       child: Container(
//         margin: EdgeInsets.all(40),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               'you answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
//             ),
//             SizedBox(height: 30),
//             QuestionsSummary(getSummaryData()),
//             SizedBox(height: 30),
//             TextButton(onPressed: () {}, child: Text('restart Quiz!')),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:second_app/data/questions.dart';
import 'package:second_app/questions_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswer,
    required this.onRestart,
  });

  final List<String> chosenAnswer;
  final void Function() onRestart;

  // builds summary data to show question + correct answer + user answer
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < chosenAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswer[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.amber.shade100,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            QuestionsSummary(summaryData),
            const SizedBox(height: 30),
            TextButton(
              onPressed: onRestart,
              child: const Text(
                'Restart Quiz!',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
