import 'dart:developer';

import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{

   StartScreen(this.startQuiz, {super.key});

   void Function() startQuiz;
  @override
  Widget build(context) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/quizbanner1.jpg', width: 300, ),
            const SizedBox(height: 300,),
            OutlinedButton.icon(onPressed: (){startQuiz() ;},style: OutlinedButton.styleFrom(foregroundColor: Colors.white, backgroundColor: Colors.amber), icon: Icon(Icons.arrow_right_alt), label: Text("start quiz")),
            const Text("Learn through the fun way", style: TextStyle(color: Color.fromARGB(255, 236, 223, 252), fontSize: 25, fontWeight: FontWeight.bold),)
            
            ],
        ),
      
      );
  }

 
}