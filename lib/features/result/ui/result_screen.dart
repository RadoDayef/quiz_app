import 'package:flutter/material.dart';
import 'package:quiz_app/features/question/data/answer.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Answer> answers = ModalRoute.of(context)!.settings.arguments as List<Answer>;
    int result() {
      int finalResult = 0;
      for (Answer answer in answers) {
        answer.rightAnswer == answer.selectedAnswer ? finalResult++ : finalResult;
      }
      return finalResult;
    }

    return Scaffold(
      body: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: answers.length,
            itemBuilder: (_, int index) {
              return Container(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(answers[index].question, style: TextStyle(color: Colors.white, fontSize: 20)),
                    Text(answers[index].selectedAnswer, style: TextStyle(color: answers[index].rightAnswer == answers[index].selectedAnswer ? Colors.green : Colors.red, fontSize: 18)),
                  ],
                ),
              );
            },
            separatorBuilder: (_, _) {
              return SizedBox(height: 12);
            },
          ),
          Text("${result()} : ${answers.length}", style: TextStyle(color: Colors.white, fontSize: 20)),
        ],
      ),
    );
  }
}
