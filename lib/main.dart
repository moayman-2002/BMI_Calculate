import 'package:flutter/material.dart';
import 'package:flutter_application_1/Result_Page.dart';
import 'package:flutter_application_1/Widgets/container_center.dart';
import 'package:flutter_application_1/Widgets/custom_container.dart';
import 'package:flutter_application_1/Widgets/end_container.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: BmiCalculate()));
}

class BmiCalculate extends StatefulWidget {
  const BmiCalculate({super.key});
  @override
  State<BmiCalculate> createState() => _BmiCalculateState();
}

class _BmiCalculateState extends State<BmiCalculate> {
  double weight = 60;
  double height = 150;
  bool isFemaleActive = false;
  bool ismActive = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff00000000),
      appBar: AppBar(
        backgroundColor: Color(0xff1A1F38),
        centerTitle: true,
        title: Text(
          "BMI calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 35,
            fontWeight: FontWeight.w700,
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 31, 0, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(41, 0, 45, 0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomContainer(
                          icon: Icons.female,
                          text: "FEMALE",
                          onTap: () {
                            isFemaleActive = true;
                            ismActive = false;
                          },
                          color: isFemaleActive
                              ? Colors.pink
                              : Color(0xff1A1F38),
                        ),
                        SizedBox(width: 50),
                        CustomContainer(
                          icon: Icons.male,
                          text: "MALE",
                          onTap: () {
                            ismActive = true;
                            isFemaleActive = false;
                          },
                          color: ismActive ? Colors.red : Color(0xff1A1F38),
                        ),
                      ],
                    ),
                    SizedBox(height: 57),
                    ContainerCenter(
                      hight: height,
                      onChanged: (newHeight) {
                        height = newHeight;
                        height++;
                        setState(() {});
                      },
                    ),
                    SizedBox(height: 85),
                    Row(
                      children: [
                        EndContainer(
                          text1: "WIEGHT",
                          wieght: weight,
                          onPressed: () {
                            setState(() {
                              weight--;
                              if (weight == 10) return;
                            });
                          },
                          onPressed2: () {
                            setState(() {
                              weight++;
                              if (weight == 10) return;
                            });
                          },
                        ),
                        SizedBox(width: 64),
                        EndContainer(
                          text1: "AGE",
                          wieght: 55,
                          onPressed: () {},
                          onPressed2: () {},
                        ),
                      ],
                    ),
                    SizedBox(height: 47),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 84,
                decoration: BoxDecoration(
                  color: Color(0xFFF10606),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: TextButton(
                  onPressed: () {
                    double bmi = weight / pow(height / 100, 2);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(bmi: bmi),
                      ),
                    );
                    setState(() {});
                  },
                  child: Text(
                    "CALCULATE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
