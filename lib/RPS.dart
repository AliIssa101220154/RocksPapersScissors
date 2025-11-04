import 'package:flutter/material.dart';
import 'dart:math' as math;

class RPS extends StatefulWidget {
  const RPS({super.key});
  @override
  _RPSState createState() => _RPSState();
}

class _RPSState extends State<RPS> {
  String userChoice = '❓';
  String computerChoice = '❓';
  int userScore = 0;
  int computerScore = 0;
  String result = '';

  final rock =
      "https://img.icons8.com/?size=100&id=gUmuWH9QIG7H&format=png&color=000000";
  final paper =
      "https://img.icons8.com/?size=100&id=17678&format=png&color=000000";
  final scissor =
      "https://img.icons8.com/?size=100&id=T4rG9LrLu-OM&format=png&color=000000";
  var random = math.Random();
  String randomComputerChoice() {
    final choices = ['rock', 'paper', 'scissors'];
    return choices[random.nextInt(3)];
  }

  void playGame(String userPick) {
    final compPick = randomComputerChoice();

    setState(() {
      userChoice = userPick;
      computerChoice = compPick;

      if (userPick == compPick) {
        result = "It's a Tie!";
      } else if ((userPick == 'rock' && compPick == 'scissors') ||
          (userPick == 'paper' && compPick == 'rock') ||
          (userPick == 'scissors' && compPick == 'paper')) {
        result = "You Win! 🎉";
        userScore++;
      } else {
        result = "You Lose 😢";
        computerScore++;
      }
    });
  }

  Widget getImage(String choice) {
    switch (choice) {
      case 'rock':
        return Image.network(rock, width: 70);
      case 'paper':
        return Image.network(paper, width: 70);
      case 'scissors':
        return Image.network(scissor, width: 70);
      default:
        return const Text('❓', style: TextStyle(fontSize: 40));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        const SizedBox(height: 60),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(height: 70),
            Text(
              'You: ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            getImage(userChoice),

            Text(
              'Computer: ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            getImage(computerChoice),
          ],
        ),

        const SizedBox(height: 30),

        // 🔹 Result text under the icons
        const SizedBox(height: 40),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            GestureDetector(
              onTap: () => playGame('rock'),
              child: Image.network(rock, width: 80),
            ),
            const SizedBox(width: 30),
            GestureDetector(
              onTap: () => playGame('paper'),
              child: Image.network(paper, width: 80),
            ),
            const SizedBox(width: 30),
            GestureDetector(
              onTap: () => playGame('scissors'),
              child: Image.network(scissor, width: 80),
            ),
          ],
        ),
        const SizedBox(height: 60),
        Text(
          result,
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        Column(),

        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.only(top: 80),
            child: Text(
              'Your Score: $userScore       Computer Score: $computerScore',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 20),

        IconButton(
          onPressed: () {
            setState(() {
              userChoice = '❓';
              computerChoice = '❓';
              userScore = 0;
              computerScore = 0;
              result = '';
            });
          },
          icon: const Icon(Icons.refresh, size: 40, color: Colors.redAccent),
          tooltip: 'Reset Game',
        ),
      ],
    );
  }
}
