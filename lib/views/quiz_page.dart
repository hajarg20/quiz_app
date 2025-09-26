import 'package:flutter/material.dart';
import 'package:quiz_app/app_brain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final AppBrain appBrain = AppBrain();
  List<Widget> answerList = [];
  int rightAnswers = 0;

  void checkAnswer(bool whatUserPicked) {
    bool correctAnswer = appBrain.getQuestionAnswer();

    setState(() {
      if (whatUserPicked == correctAnswer) {
        rightAnswers++;
        answerList.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Icon(Icons.thumb_up, color: Colors.green),
          ),
        );
      } else {
        answerList.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Icon(Icons.thumb_down, color: Colors.red),
          ),
        );
      }

      if (appBrain.isFinished()) {
        _showResultAlert();
      } else {
        appBrain.nextQuestion();
      }
    });
  }

  void _showResultAlert() {
    Alert(
      context: context,
      type: AlertType.success,
      title: "انتهى الاختبار 🎉",
      desc: "لقد جاوبت على $rightAnswers إجابة صحيحة",
      buttons: [
        DialogButton(
          color: Colors.blue,
          child: const Text(
            "إعادة المحاولة",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          onPressed: () {
            Navigator.pop(context);
            setState(() {
              appBrain.reset();
              answerList.clear();
              rightAnswers = 0;
            });
          },
        ),
      ],
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerList),

        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(appBrain.getQuestionImage()),
              const SizedBox(height: 20),
              Text(
                appBrain.getQuestionText(),
                style: const TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => checkAnswer(true),
              child: const Text(
                'صحيح',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => checkAnswer(false),
              child: const Text(
                'خطأ',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
