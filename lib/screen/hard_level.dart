import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import 'result_page.dart';

class HardLevel extends StatefulWidget {
  const HardLevel({super.key});

  @override
  State<HardLevel> createState() => _HardLevelState();
}

class _HardLevelState extends State<HardLevel> {
  int currentQuestion = 0;
  int timeLeft = 20;
  int correctAnswers = 0;
  Timer? timer;
  String? selectedAnswer;
  late List<Map<String, dynamic>> questions;

  final player = AudioPlayer();

  List<Map<String, dynamic>> generateHardQuestions(int count) {
    Random random = Random();
    List<Map<String, dynamic>> questions = [];

    for (int i = 0; i < count; i++) {
      int a = random.nextInt(10) + 1;
      int b = random.nextInt(10) + 1;
      String question = "";
      int answer = 0;

      int operation = random.nextInt(4);
      switch (operation) {
        case 0:
          question = "$a + $b = ?";
          answer = a + b;
          break;
        case 1: //
          if (b > a) {
            int temp = a;
            a = b;
            b = temp;
          }
          question = "$a - $b = ?";
          answer = a - b;
          break;
        case 2: //
          question = "$a * $b = ?";
          answer = a * b;
          break;
        case 3: //
          answer = a;
          int divisor = b;
          int dividend = a * b;
          question = "$dividend / $divisor = ?";
          break;
      }
      Set<String> options = {answer.toString()};
      while (options.length < 4) {
        int wrong = answer + random.nextInt(10) - 5;
        if (wrong > 0) options.add(wrong.toString());
      }

      List<String> optionList = options.toList()..shuffle();

      questions.add({
        "question": question,
        "options": optionList,
        "answer": answer.toString(),
      });
    }

    return questions;
  }


  @override
  void initState() {
    super.initState();
    questions = generateHardQuestions(10);
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        nextQuestion();
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        timeLeft = 20;
        selectedAnswer = null;
      });
    } else {
      timer?.cancel();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(
            correct: correctAnswers,
            incorrect: questions.length - correctAnswers,
            level: 2, // Easy
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var question = questions[currentQuestion];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 280,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFD014FF), Color(0xFFB81CF5)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 40,
                    left: 20,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 30),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                height: 50,
                                width: 50,
                                child: CircularProgressIndicator(
                                  value: timeLeft / 20,
                                  strokeWidth: 5,
                                  color: Colors.purple,
                                ),
                              ),
                              Text(
                                "$timeLeft",
                                style: GoogleFonts.expletusSans(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Question ${currentQuestion + 1}/${questions.length}",
                            style: GoogleFonts.expletusSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            question["question"],
                            style: GoogleFonts.expletusSans(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            ...question["options"].map<Widget>((opt) {
              Color? bgColor;
              if (selectedAnswer != null) {
                if (opt == question["answer"]) {
                  bgColor = Colors.green.shade300;
                } else if (opt == selectedAnswer) {
                  bgColor = Colors.red.shade300;
                }
              }

              return GestureDetector(
                onTap: selectedAnswer == null
                    ? () {
                  setState(() {
                    selectedAnswer = opt;
                    if (opt == question["answer"]) {
                      correctAnswers++;
                      player.play(AssetSource('sounds/correct-356013.mp3'));
                    }else{
                      player.play(AssetSource('sounds/wrong-answer.mp3'));
                    }
                  });
                  Future.delayed(const Duration(seconds: 1), nextQuestion);
                }
                    : null,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: bgColor ?? Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.purple, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      opt,
                      style: GoogleFonts.expletusSans(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}