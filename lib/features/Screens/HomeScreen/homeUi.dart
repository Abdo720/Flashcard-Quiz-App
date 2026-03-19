import 'package:flashcard_quiz_app/core/constans.dart';
import 'package:flashcard_quiz_app/features/Screens/AddScreen/addcard.dart';
import 'package:flashcard_quiz_app/features/Screens/EdietScreen/editcard.dart';
import 'package:flashcard_quiz_app/features/card/CardUi.dart';
import 'package:flutter/material.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  final PageController _pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => Addcard()),
          );

          setState(() {});
        },
        backgroundColor: Colors.black,
        child: Icon(Icons.add, color: Colors.white),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Questions", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Center(
        child: PageView.builder(
          controller: _pageController,
          itemCount: Constans.questions.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditCard(
                      question: Constans.questions[index],
                      answer: Constans.answers[index],
                      index: index,
                    ),
                  ),
                );

                setState(() {});
              },
              child: SizedBox(
                width: 300,
                child: CardUi(
                  question: Constans.questions[index],
                  answer: Constans.answers[index],
                  onClickNext: () {
                    if (index < Constans.questions.length - 1) {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  onClickBack: () {
                    if (index > 0) {
                      _pageController.previousPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
