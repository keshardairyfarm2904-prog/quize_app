class ModelQuestions {
     const ModelQuestions(this.questionText, this.answeres);

   final String questionText;
   final List<String> answeres;

    List<String> getShuffledAnswers(){
      final shuffledList = List.of(answeres);
      shuffledList.shuffle();
      return shuffledList;
    }   
}