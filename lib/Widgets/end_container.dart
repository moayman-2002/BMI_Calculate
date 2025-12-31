import 'package:flutter/material.dart';

class EndContainer extends StatefulWidget {
  EndContainer({
    super.key,
    required this.text1,
    required this.wieght,
    required this.onPressed,
    required this.onPressed2,
  });
  final String text1;
  double wieght;
  void Function()? onPressed;
  void Function()? onPressed2;

  @override
  State<EndContainer> createState() => _EndContainerState();
}

class _EndContainerState extends State<EndContainer> {
  int text2 = 20;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0XFF1A1F38),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              widget.text1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "${widget.wieght}",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: widget.onPressed,
                  icon: Icon(Icons.remove),
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                ),
                IconButton(
                  onPressed: widget.onPressed2,
                  icon: Icon(Icons.add),
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
