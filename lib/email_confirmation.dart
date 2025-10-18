import 'package:flutter/material.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class EmailConfirmation extends StatefulWidget {
  const EmailConfirmation({super.key});

  @override
  State<EmailConfirmation> createState() => _EmailConfirmationState();
}

class _EmailConfirmationState extends State<EmailConfirmation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 70),
            width: 220,
            height: 220,
            child: Image.asset("assets/confirmation.png"),
          ),
          Text(
            "Email Confirmation",
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: "gilory regular",
              fontSize: 20,
              color: Color(0XFF444444),
            ),
          ),
          Text(
            "Please check your email to verify \n              your registration",
            style: TextStyle(
              fontSize: 13,
              fontFamily: "gilory regualr",
              fontWeight: FontWeight.w400,
              color: Color(0XFF444444),
            ),
          ),


          SizedBox(
            height:90,
          ),


          InkWell(
            onTap:(){
              Navigator.pushNamed(context, RouteNames.passwordChangeOne);

            },
              child: CustomContainer(title: "Next",)),
        ],
      ),
    );
  }
}
