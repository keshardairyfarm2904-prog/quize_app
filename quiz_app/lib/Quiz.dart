import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:quiz_app/Questions.dart';
import 'package:quiz_app/ResultScreen.dart';
import 'package:quiz_app/StartScreen.dart';
import 'package:quiz_app/quiz_data.dart';

class Quiz extends StatefulWidget{

  @override
  State<StatefulWidget> createState(){
    return _QuizState(); 
  }

}

class _QuizState extends State<Quiz>{

  Widget? acative_screen;
  List<String> selectedAnswers = [];

  void chooseAnswer(String answer){
    selectedAnswers.add(answer);
    if(selectedAnswers.length == allData.length){
      setState(() {
        
        acative_screen = Resultscreen(chooseAnswer: selectedAnswers, onRestart: restartQuiz,);
        selectedAnswers = [];
      });
    }
  }

  void restartQuiz(){
    setState(() {
      selectedAnswers = []; 
      acative_screen = Questions(onSelectAnswer: chooseAnswer);
    });
  }

  @override
  void initState() {
    acative_screen = StartScreen(switchScreen);
    super.initState();
  }

  void switchScreen(){
    setState(() {
      acative_screen = Questions(onSelectAnswer: chooseAnswer,);
    });
  }

  @override
  Widget build(BuildContext context){
    return MaterialApp(
       debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors:  [Colors.purple, Colors.redAccent], begin: Alignment.topLeft, end: Alignment.topRight),
    
          
          ),
          child: acative_screen,
        ),
      ),
    );
  }
}

/*

*/