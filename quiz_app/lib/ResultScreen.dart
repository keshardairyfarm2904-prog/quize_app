import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quiz_app/QuestionSummary.dart';
import 'package:quiz_app/quiz_data.dart';

class Resultscreen extends StatelessWidget{
  
  const Resultscreen({super.key, required this.chooseAnswer, required this.onRestart});
  final List<String> chooseAnswer;
  final VoidCallback onRestart;

  List<Map<String, Object>> getSummaryData(){
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i<chooseAnswer.length; i++){
      summary.add(
        {
          'question_index': i,
          'question': allData[i].questionText,
          'correct_answer': allData[i].answeres[0],
          'user_answer': chooseAnswer[i]
        }
      );
    }

    return summary;

  }
  
  void switchScreen(){
    
  }
  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final totalQuestions = allData.length;
    final totalCorrectQuestions = summaryData.where((item){
      return item['user_answer'] == item['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container( 
        margin: const EdgeInsets.all(40),
        child: Column(children: [
          SizedBox(height: 20,),
          Text(
            'you answered ${totalCorrectQuestions} answers out of ${totalQuestions} questions correctly',
            textAlign: TextAlign.center,
           style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),), 
          const SizedBox(height: 30,),
          Expanded(child: Questionsummary(summaryData),),
           
           SizedBox(height: 30,),
           TextButton(onPressed: onRestart, child: Text('Restart Quiz'))
        ],),
      ),
    );
  }
  
}