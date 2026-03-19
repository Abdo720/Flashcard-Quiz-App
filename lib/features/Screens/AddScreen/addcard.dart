import 'package:flashcard_quiz_app/core/constans.dart';
import 'package:flutter/material.dart';

class Addcard extends StatefulWidget {
  const Addcard({super.key});

  @override
  State<Addcard> createState() => _AddcardState();
}

class _AddcardState extends State<Addcard> {
  TextEditingController question = TextEditingController();
  TextEditingController answer = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Add Questions", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        child: Column(
          children: [
            Spacer(),
            TextField(
              controller: question,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                label: Text(
                  "ADD The Question",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: .bold,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: answer,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                label: Text(
                  "ADD The Answer",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: .bold,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                onPressed: () {
                  Constans.questions.add(question.text);
                  Constans.answers.add(answer.text);

                  Navigator.pop(context);
                },
                child: Text(
                  "ADD CARD",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
