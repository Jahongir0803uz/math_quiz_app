import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:math_quiz_app/screen/easy_level.dart';
import 'package:math_quiz_app/screen/hard_level.dart';
import 'package:math_quiz_app/screen/medium_level.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF288EA),
      appBar: AppBar(
        backgroundColor: Color(0xFFD014FF),
        title: Text('Quizzly',
        style: GoogleFonts.expletusSans(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 30,
          letterSpacing: 3,
        ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 45),
            child: Center(
              child: Text('Welcome to Quizzly!',
              style: GoogleFonts.expletusSans(
                color: Color(0xFF55217B),
                fontWeight: FontWeight.bold,
                fontSize: 30,
                letterSpacing: 3,
              ),
              ),
            ),
          ),
          SizedBox(height: 30,),
          Center(
            child: Text(
                'With Quizzly, you can improve\nyour thinking, intelligence and\nlogical skills.',
              style: GoogleFonts.expletusSans(
                color: Color(0xFF55217B),
                fontWeight: FontWeight.bold,
                fontSize: 20,
                letterSpacing: 3,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 160,),
          Center(
            child: Text(
              'Choose the appropriate level...',
              style: GoogleFonts.expletusSans(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30,),
          Center(child: LevelButton(level: 'Easy', onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => EasyLevel()));
          },)),
          SizedBox(height: 30,),
          Center(child: LevelButton(level: 'Medium', onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => MediumLevel()));
            },)),
          SizedBox(height: 30,),
          Center(child: LevelButton(level: 'Hard', onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => HardLevel()));
          },)),
          SizedBox(height: 30,),

        ],
      ),
    );
  }
}

class LevelButton extends StatelessWidget {
  final String level;
  final VoidCallback onPressed;

  const LevelButton({
    required this.level,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFD014FF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: const Size(250, 50),
      ),
      onPressed: onPressed,
      child: Text(
        level,
        style: GoogleFonts.expletusSans(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }
}

