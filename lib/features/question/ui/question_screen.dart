import 'package:flutter/material.dart';
import 'package:quiz_app/features/question/data/answer.dart';
import 'package:quiz_app/features/question/data/question.dart';
import 'package:quiz_app/features/result/ui/result_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int? currentAnswer;
  int currentQuestionIndex = 0;
  List<Question> questions = [
    Question(answers: ["Nokia", "Samsung", "Google", "Apple"], question: "How is the owner of flutter?", rightAnswer: 2),
    Question(answers: ["Apple", "Microsoft", "Oppo", "Google"], question: "How is the owner of Iphone?", rightAnswer: 0),
    Question(answers: ["Music", "Video", "Live", "All"], question: "Youtube is ____ platform?", rightAnswer: 3),
    Question(answers: ["True", "False"], question: "Is flutter a native android framework?", rightAnswer: 1),
  ];
  List<Answer> answers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Simple Quiz App", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Question ${currentQuestionIndex + 1} : ${questions.length}", style: TextStyle(color: Colors.white, fontSize: 20)),
            SizedBox(height: 50),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(25),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Text(questions[currentQuestionIndex].question, style: TextStyle(color: Colors.black, fontSize: 20)),
                ),
                Positioned(
                  top: -20,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.done, color: Colors.green),
                  ),
                ),
                Positioned(left: -20, child: CircleAvatar(radius: 20, backgroundColor: Colors.black)),
                Positioned(right: -20, child: CircleAvatar(radius: 20, backgroundColor: Colors.black)),
              ],
            ),
            SizedBox(height: 25),
            Center(
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.5,
                child: ListView.separated(
                  itemCount: questions[currentQuestionIndex].answers.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, int index) {
                    String answer = questions[currentQuestionIndex].answers[index];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          currentAnswer = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: currentAnswer != null && currentAnswer == index ? Colors.amber : Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: Text(answer, style: TextStyle(color: Colors.black, fontSize: 18)),
                      ),
                    );
                  },
                  separatorBuilder: (_, _) {
                    return SizedBox(height: 12);
                  },
                ),
              ),
            ),
            SizedBox(height: 25),
            InkWell(
              onTap: () {
                setState(() {
                  answers.add(
                    Answer(
                      question: questions[currentQuestionIndex].question,
                      rightAnswer: questions[currentQuestionIndex].answers[questions[currentQuestionIndex].rightAnswer],
                      selectedAnswer: currentAnswer == null ? "" : questions[currentQuestionIndex].answers[currentAnswer!],
                    ),
                  );
                  for (Answer answer in answers) {
                    print(answer.rightAnswer == answer.selectedAnswer);
                    print(answer.rightAnswer);
                    print(answer.selectedAnswer);
                  }
                  currentAnswer = null;
                  currentQuestionIndex >= 3 ? Navigator.of(context).push(MaterialPageRoute(builder: (_) => ResultScreen())) : currentQuestionIndex++;
                });
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(12)),
                child: Text("Next", style: TextStyle(color: Colors.black, fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
