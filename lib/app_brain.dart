//import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';
import 'question.dart';

class AppBrain {
  int _questionNumber = 0;
  //list of all the questions images answers
  List<Question> _questionGroup = [
    Question(
      q: "عدد الكواكب في المجموعة الشمسية 8",
      i: "images/image-1.jpg",
      a: true,
    ),
    Question(q: "القطط حيوانات لاحمة", i: "images/image-2.jpg", a: true),
    Question(
      q: "الصين موجودة في القارة الإفريقية",
      i: "images/image-3.jpg",
      a: false,
    ),
    Question(q: "الأرض مسطحة وليست كروية", i: "images/image-4.jpg", a: false),
    Question(
      q: "باستطاعة الإنسان البقاء على قيد الحياة من دون أكل اللحوم",
      i: "images/image-5.jpg",
      a: true,
    ),
    Question(
      q: "الشمس تدور حول الأرض و الأرض تدور حول القمر",
      i: "images/image-6.jpg",
      a: false,
    ),
    Question(
      q: "الفهد يركد بسرعة مائة وعشرين كيلومترا",
      i: "images/image-7.jpg",
      a: true,
    ),
    Question(
      q: "تقطع الجزائر في شمال إفريقيا",
      i: "images/image-8.jpg",
      a: true,
    ),
  ];

  void nextQuestion() {
    if (_questionNumber < _questionGroup.length - 1) {
      _questionNumber++;
    }
  }

  String getQuestionText() {
    return _questionGroup[_questionNumber].questionText;
  }

  String getImageText() {
    return _questionGroup[_questionNumber].questionImage;
  }

  bool getQuestionAnswer() {
    return _questionGroup[_questionNumber].questionAnswer;
  }

  bool isFinished() {
    if (_questionNumber >= _questionGroup.length - 1) {
      return true;
    } else {
      return false;
    }
  }

  void reset() {
    _questionNumber = 0;
  }
}
