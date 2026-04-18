import 'package:flutter/material.dart';

//generate any quetions images answers
class Question {
  //3properties in any question
  String questionText;
  String questionImage;
  bool questionAnswer;
  //this is a constractor
  Question({required String q, required String i, required bool a})
    : questionText = q,
      questionImage = i,
      questionAnswer = a;
}
