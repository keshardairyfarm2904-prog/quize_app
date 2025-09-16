import 'package:flutter/material.dart';

class Questionsummary extends StatelessWidget{
  const Questionsummary(this.summaryData, { super.key});

  final List<Map<String, Object>> summaryData;
  
  @override
  Widget build(BuildContext context) {
   return SizedBox(
     child: SingleChildScrollView(
       child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: summaryData.map((data) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(((data['question_index'] as int) + 1).toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(data['question'] as String, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                    const SizedBox(height: 8),
                    Text("Correct answer: ${data['correct_answer']}"),
                    const SizedBox(height: 8),
                    Text("You chose: ${data['user_answer']}"),
                    Divider(height: 10,)
                  ],
                ),
              ),
              
            ],
          ),
        );
      }).toList(),
       ),
     ),
   );

  }

}