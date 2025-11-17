// import 'package:flutter/material.dart';
// import 'package:second_app/answer_button.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:second_app/data/questions.dart';

// class QuestionsScreen extends StatefulWidget {
//   const QuestionsScreen({super.key, required this.onSelectAnswer});
//   final void Function(String answer) onSelectAnswer;
//   @override
//   State<QuestionsScreen> createState() {
//     return _QuestionsScreenState();
//   }
// }

// class _QuestionsScreenState extends State<QuestionsScreen> {
//   var currentQuestionIndex = 0;
//   void answerQuestion(onselectAnswer) {
//     widget.onSelectAnswer(
//       questions[currentQuestionIndex].getShuffledAnswers()[0],
//     );
//     setState(() {
//       currentQuestionIndex++;
//     });
//   }

//   @override
//   Widget build(context) {
//     final currentQuestion = questions[currentQuestionIndex];

//     return SizedBox(
//       width: double.infinity,
//       child: Container(
//         margin: EdgeInsets.all(40),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text(
//               currentQuestion.text,
//               style: /*TextStyle(
//                 color: Colors.amber.shade100,
//                 fontSize: 26,
//                 fontWeight: FontWeight.bold,
//               ),*/ GoogleFonts.lato(
//                 color: Colors.amber.shade100,
//                 fontSize: 26,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 30),
//             ...currentQuestion.getShuffledAnswers().map((answer) {
//               /*... is a spread operator that spreads the list into individual widgets and then
//               map is basically a for loop that loops through each answer in the listand then 
//               creates an AnswerButton for each answer*/
//               return AnswerButton(
//                 answerText: answer,
//                 onTap: () {
//                   answerQuestion(answer);
//                 },
//               );
//             }),
//             // AnswerButton(
//             //   answerText: currentQuestion.answers[0],
//             //   onTap: () {
//             //     // Handle answer selection
//             //   },
//             // ),
//             // AnswerButton(
//             //   answerText: currentQuestion.answers[1],
//             //   onTap: () {
//             //     // Handle answer selection
//             //   },
//             // ),
//             // AnswerButton(
//             //   answerText: currentQuestion.answers[2],
//             //   onTap: () {
//             //     // Handle answer selection
//             //   },
//             // ),
//             // AnswerButton(
//             //   answerText: currentQuestion.answers[3],
//             //   onTap: () {
//             //     // Handle answer selection
//             //   },
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:second_app/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_app/data/questions.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});
  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  // Corrected: Now passes the answer user actually selected
  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: GoogleFonts.lato(
                color: Colors.amber.shade100,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // spread operator and mapping through answers
            ...currentQuestion.getShuffledAnswers().map((answer) {
              return AnswerButton(
                answerText: answer,
                onTap: () {
                  answerQuestion(answer);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
