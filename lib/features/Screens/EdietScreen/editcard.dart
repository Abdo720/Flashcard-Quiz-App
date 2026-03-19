import 'package:flashcard_quiz_app/core/constans.dart';
import 'package:flutter/material.dart';

class EditCard extends StatefulWidget {
  String question;
  String answer;
  int index;
  EditCard({
    super.key,
    required this.question,
    required this.answer,
    required this.index,
  });

  @override
  State<EditCard> createState() => _EditCardState();
}

class _EditCardState extends State<EditCard> {
  late TextEditingController question;
  late TextEditingController answer;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    question = TextEditingController(text: widget.question);
    answer = TextEditingController(text: widget.answer);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Edit Card", style: TextStyle(color: Colors.black)),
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
                  "The Question",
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
                  "The Answer",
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
                  Constans.questions[widget.index] = question.text;
                  Constans.answers[widget.index] = answer.text;

                  Navigator.pop(context);
                },
                child: Text(
                  "EDIT CARD",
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
