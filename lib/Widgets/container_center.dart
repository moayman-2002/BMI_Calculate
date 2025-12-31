import 'package:flutter/material.dart';

class ContainerCenter extends StatefulWidget {
  ContainerCenter({super.key, required this.hight, required this.onChanged});
  double hight;
  void Function(double) onChanged;

  @override
  State<ContainerCenter> createState() => _ContainerCenterState();
}

class _ContainerCenterState extends State<ContainerCenter> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //width: 334,
      //height: 189,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Color(0xff1A1F38), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text(
            "HIEGHT",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500),
          ),
          Text(
            "${widget.hight.toStringAsFixed(2)}(CM)",
            style: TextStyle(
                color: Colors.white, fontSize: 30, fontWeight: FontWeight.w400),
          ),
          Slider(
            value: widget.hight,
            min: 150,
            max: 220,
            activeColor: Colors.blue,
            inactiveColor: Colors.white,
            onChanged: widget.onChanged,
          )
        ],
      ),
    );
  }
}
