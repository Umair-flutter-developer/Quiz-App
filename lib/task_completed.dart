import 'package:flutter/material.dart';
import 'package:quiz_app/routenames.dart';

import 'custom.dart';

class TaskCompleted extends StatelessWidget {
  const TaskCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text("Task 1 Completed",
              style:TextStyle(
                fontFamily: "gilory medium",
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color:Color(0XFF444444),
              ),),
            ),


            Image.asset("assets/task compleetd.png"),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text("You've earend ",
              style:TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 17,
                fontFamily: "gilory regualr",
                color:Color(0XFF717171),
              ),),
              Text("4 points ",
              style:TextStyle(
                fontFamily: "gilory medium",
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color:  Color(0XFF717171),
              ),),
              Text("In the ",
              style:TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 17,
                fontFamily: "gilory regular",
                color:Color(0XFF717171),
              ),),
            ],),


            Text("Task 1",
            style:TextStyle(
              fontFamily: "gilory medium",
              fontSize: 17,
              color:Color(0XFF717171),
              fontWeight: FontWeight.w700,
            ),),

            SizedBox(height:60),

            InkWell(
                onTap:(){
                  Navigator.pushNamed(context, RouteNames.homeScreen);
                },child: CustomContainer(title: "Back to Home Screen",)),
          ],
        ),
      ),
    );
  }
}
