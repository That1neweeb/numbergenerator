import 'dart:math';

class DashboardViewmodel {
  final random = Random();
  late int firstNumber;
  late int secondNumber;
  int correct = 0;
  int incorrect = 0;
  int round = 1;
  bool gameOver = false;
  late String result;
  // random integer between 0 and 99
  void numbergenerator() {
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;
    while (firstNumber == secondNumber) {
      firstNumber = random.nextInt(100) + 1;
    }
  }

  // check numbers
  void checkAnswer(int selectedNum) {
    if (gameOver) return;

    if (selectedNum == firstNumber && firstNumber > secondNumber) {
      correct++;
    } else if (selectedNum == secondNumber && secondNumber > firstNumber) {
      correct++;
    } else {
      incorrect++;
    }
    round++;
    if (round > 10) {
      gameOver = true;
      checkResult();
      return;
    }
    numbergenerator();
  }

  void checkResult() {
    if (correct > 5) {
      result = "You won";
    } else {
      result = "You lost";
    }
  }

  void clearGame() {
    round = 1;
    correct = 0;
    incorrect = 0;
    gameOver = false;
    result = "";

    numbergenerator();
  }
}
