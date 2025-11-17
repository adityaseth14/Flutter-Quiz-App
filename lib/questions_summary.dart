// import 'package:flutter/material.dart';

// class QuestionsSummary extends StatelessWidget{
//   const QuestionsSummary(this.summaryData,{super.key});
//   final List<Map<String, Object>> summaryData;
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height:300,
//       child:SingleChildScrollView(
//         child: Column(
//           children: summaryData.map((data) {
//             return Row(
//               children: [
//                 Text(((data['questions_index']as int)+1).toString()),
//                 Expanded(
//                   child: Column(children: [
//                     Text(data['questions'] as String),
//                     const SizedBox(height: 5),
//                     Text(data['user_answer'] as String),
//                     Text(data['correct_answer'] as String),
//                   ],),
//                 )
//               ],
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// } 


import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});
  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            final isCorrect =
                data['user_answer'] == data['correct_answer'];

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question number circle
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCorrect
                          ? Colors.greenAccent
                          : Colors.redAccent,
                    ),
                    child: Text(
                      ((data['question_index'] as int) + 1).toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Question and answers
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['question'] as String,
                          style: TextStyle(
                            color: Colors.amber.shade100,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Your answer: ${data['user_answer'] as String}',
                          style: TextStyle(
                            color: isCorrect
                                ? Colors.greenAccent
                                : Colors.redAccent,
                          ),
                        ),
                        Text(
                          'Correct answer: ${data['correct_answer'] as String}',
                          style: const TextStyle(
                            color: Colors.lightGreenAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
