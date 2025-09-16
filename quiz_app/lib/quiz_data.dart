import 'package:quiz_app/model_questions.dart';



    List<ModelQuestions> allData = [
        ModelQuestions(
          " What is the correct syntax for a main method in a Java application?"
          , [
            "public static void main(String[] args)",
            "public void main(String args[])",
            "public static int main(String[] args)",
            "static public void main(String args[])",
          ]),
           ModelQuestions(
          "Which of the following data types has the smallest range of values?Which of the following data types has the smallest range of values?"
          , [
            "int",
            "long",
            "byte",
            "short"
          ]),
        ModelQuestions("which language is used in Spring Boot?", 
          [
            "Python",
            "JavaScript",
            "Java",
            "CPP"
          ]
        ),
        ModelQuestions("Which of the following is not a valid Java keyword?", 
        [
          "typedef",
          "abstract",
          "class",
          "implements"
        ]
        )
    ];
