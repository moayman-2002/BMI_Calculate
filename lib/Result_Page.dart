import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key, required this.bmi});
  final double bmi;

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  String result = '';
  double bmi = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.bmi < 25) {
      result = 'UnderWeight';
    } else if (widget.bmi < 35) {
      result = 'Normal';
    } else {
      result = 'OverWeight';
    }
    Color getResultColor(double bmi) {
      if (bmi < 25) {
        return Colors.orange;
      } else if (bmi < 35) {
        return Colors.green;
      } else {
        return Colors.red;
      }
    }

    return Scaffold(
      backgroundColor: Color(0XFF0A0E21),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Result:",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  InkWell(
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28),
            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.all(41),
              width: 383,
              height: 535,
              decoration: BoxDecoration(
                color: Color(0xff1A1F38),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    result,
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.w700,
                      color: getResultColor(widget.bmi),
                    ),
                  ),
                  SizedBox(height: 70),
                  Text(
                    widget.bmi.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
