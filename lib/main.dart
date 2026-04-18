import 'package:flutter/material.dart';
import 'app_brain.dart';
import 'package:adaptive_dialog/adaptive_dialog.dart';

AppBrain appBrain = AppBrain();
void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 41, 202, 255),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 31, 119, 251),
          title: Text('اختبارات الذكاء'),
        ),
        body: Padding(padding: const EdgeInsets.all(20.0), child: ExamPage()),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  // List<String> questions = [
  //   "عدد الكواكب في المجموعة الشمسية 8", // true
  //   "القطط حيوانات لاحمة", // true
  //   "الصين موجودة في القارة الإفريقية", // false
  //   "الأرض مسطحة وليست كروية", // false
  // ];
  // List<String> questionImage = [
  //   "images/image-1.jpg",
  //   "images/image-2.jpg",
  //   "images/image-3.jpg",
  //   "images/image-4.jpg",
  // ];
  //  List<bool> answwers = [true, true, false, false];

  List<Widget> answerResult = [
    // Padding(
    //   padding: const EdgeInsets.all(3.0),
    //   child: Icon(Icons.thumb_up, color: Colors.green),
    // ),
    // Padding(
    //   padding: const EdgeInsets.all(3.0),
    //   child: Icon(Icons.thumb_down, color: Colors.red),
    // ),
  ];
  int rightAnswers = 0;
  void checkAnswer(bool userAnswer) async {
    bool correctAnswer = appBrain.getQuestionAnswer();
    bool quizFinished = appBrain.isFinished();
    //update the state of the app to show the result of the user's answer
    setState(() {
      if (userAnswer == correctAnswer) {
        rightAnswers++;
      }
      if (userAnswer == correctAnswer) {
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(
              Icons.thumb_up,
              color: const Color.fromARGB(255, 115, 255, 1),
            ),
          ),
        );
      } else {
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_down, color: Colors.red),
          ),
        );
      }
      if (!quizFinished) {
        appBrain.nextQuestion();
      }
    });
    await Future.delayed(Duration(milliseconds: 300));
    // the alert dialog will be here
    if (quizFinished) {
      OkCancelResult result = await showOkCancelAlertDialog(
        context: context,
        title: "انتهت الأسئلة",

        message: "لقد أجبت على $rightAnswers من ${7} سؤال بشكل صحيح",
        okLabel: "إعادة",
        cancelLabel: "خروج",
      );

      if (result == OkCancelResult.ok) {
        setState(() {
          appBrain.reset();
          answerResult.clear();
          rightAnswers = 0;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        //result will be her in a ROW
        Row(children: answerResult),
        // image and question السؤال
        Expanded(
          flex: 6,
          child: Column(
            children: [
              Image.asset(
                //appbrain.questionGroup[questionNumber].questionImage,
                appBrain.getImageText(),
                height: 270.0,
                //height: MediaQuery.of(context).size.height * 0.3,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 20.0),
              Text(
                //appbrain.questionGroup[questionNumber].questionText,
                appBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24.0,
                  color: const Color.fromARGB(255, 147, 7, 152),
                ),
              ),
            ],
          ),
        ),
        //button 1 صح
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 2, 247, 10),
              ),
              child: Text(
                "صح",
                style: TextStyle(fontSize: 34.0, color: Colors.white),
              ),
              onPressed: () {
                checkAnswer(true);
              },
            ),
          ),
        ),
        //button 2 خطأ
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 252, 1, 1),
              ),
              child: Text(
                "خطأ",
                style: TextStyle(fontSize: 34.0, color: Colors.white),
              ),

              onPressed: () {
                checkAnswer(false);
              },
            ),
          ),
        ),
      ],
    );
  }
}
