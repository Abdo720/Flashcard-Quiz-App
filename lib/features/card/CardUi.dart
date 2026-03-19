import 'package:flutter/material.dart';

class CardUi extends StatelessWidget {
  final String question;
  final String answer;
  final VoidCallback onClickNext;
  final VoidCallback onClickBack;

  CardUi({
    super.key,
    required this.question,
    required this.answer,
    required this.onClickNext,
    required this.onClickBack,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      // يحط الكارد في نص الشاشة
      child: AnimatedContainer(
        height: 500, // ارتفاع ثابت
        width: 350, // ممكن تعدل حسب رغبتك
        duration: Duration(seconds: 1),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.all(16), // مسافة من الحواف
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround, // يوزع العناصر بالتساوي
          children: [
            Column(
              children: [
                Text(
                  "Question:",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  question,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: onClickBack,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Previous",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: Colors.white,
                        content: Text(
                          answer,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Show Answer",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onClickNext,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Next",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
