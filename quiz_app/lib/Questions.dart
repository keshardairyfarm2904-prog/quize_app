import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/AnswerButton.dart';
import 'package:quiz_app/model_questions.dart';
import 'package:quiz_app/quiz_data.dart';

class Questions extends StatefulWidget{

const Questions({super.key, required this.onSelectAnswer});
final void Function(String answer) onSelectAnswer;

  @override
  State<StatefulWidget> createState(){
    return _QuestionState();
  }
}

class _QuestionState extends State<Questions>{
  var currentQuestionIndex = 0;

  
  void answerQuestion(String selectedAnswer){
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
       currentQuestionIndex = currentQuestionIndex + 1;

    });
   
  }
 

  @override
  Widget build(BuildContext context){
     final currentQuestion = allData[currentQuestionIndex];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(  
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            /*
              1. dubugging flutter app
              2. expanded widget
              3. SingleChildScroll widget
              4. Navigator 
                a. Material Route Navigator,
                b. named route navigator.
            */
            children: [
              Text(allData[currentQuestionIndex].questionText, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20), textAlign: TextAlign.center,),
              Divider(height: 10, color: Colors.black,),
              SizedBox(height: 30,),
        ...currentQuestion.getShuffledAnswers().map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: AnswerButton(
                  answerText: item,
                  onTap: (){answerQuestion(item);},
                ),
              );
            }),
              
            ],
        ),
      ),
    );
  }
}

