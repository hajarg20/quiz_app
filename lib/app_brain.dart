import 'package:quiz_app/models/quistion_model.dart';

class AppBrain {
  int _questionNum = 0;

  final List<Question> _questionGroup = [
    Question(
      image: 'images/image-1.jpg',
      answer: true,
      text: 'عدد الكواكب في المجموعة الشمسية 8 كوكب',
    ),
    Question(
      image: 'images/image-2.jpg',
      answer: true,
      text: 'القطط هي حيوانات لاحمة',
    ),
    Question(
      image: 'images/image-3.jpg',
      answer: false,
      text: 'الصين موجودة في القارة الافريقية',
    ),
    Question(
      image: 'images/image-4.jpg',
      answer: false,
      text: 'الارض مسطحة وليست كروية',
    ),
    Question(
      image: 'images/image-5.jpg',
      answer: true,
      text: 'باستطاعة الانسان البقاء ع قيد الحياة بدون اكل لحوم',
    ),
    Question(
      image: 'images/image-6.jpg',
      answer: false,
      text: 'الشمس تدور حول الارض والارض تدور حول القمر',
    ),
    Question(
      image: 'images/image-7.jpg',
      answer: false,
      text: 'الحيوانات لا تشعر بالالم',
    ),
  ];

  void nextQuestion() {
    if (_questionNum < _questionGroup.length - 1) {
      _questionNum++;
    }
  }

  String getQuestionText() => _questionGroup[_questionNum].text;
  String getQuestionImage() => _questionGroup[_questionNum].image;
  bool getQuestionAnswer() => _questionGroup[_questionNum].answer;

  bool isFinished() => _questionNum >= _questionGroup.length - 1;

  void reset() {
    _questionNum = 0;
  }
}
