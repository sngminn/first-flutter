import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<String> answers = [
    "무조건 하기",
    "절대 금지",
    "내일 다시 질문하기",
    "엄마한테 물어보기",
    "그냥 잠들기",
    "치킨 주문하기",
  ];

  String message = "무엇을 할까요?";

  void changeMessage() {
    setState(() {
      int randomIndex = Random().nextInt(answers.length);
      message = answers[randomIndex];
    });
  }

  Widget _buildOracleText() {
    return Text(
      message,
      style: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: Colors.amber,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildDecisionButton() {
    return ElevatedButton(
      onPressed: changeMessage,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      ),
      child: Text("답변 받기", style: TextStyle(fontSize: 20)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: Text("결정의 신")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("답을 원한다면...", style: TextStyle(color: Colors.grey)),
              SizedBox(height: 20),
              _buildOracleText(),
              SizedBox(height: 50),
              _buildDecisionButton(),
            ],
          ),
        ),
      ),
    );
  }
}
