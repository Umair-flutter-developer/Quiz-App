import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';


class ForgotPasswordScreenOne extends StatelessWidget {
  const ForgotPasswordScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(

        // ROOT COLUMN
        child: Column(
          children: [

            // HERE I AM SHOWING BACK BUTTON AND FORGOT PASSWORD :  PART 1
            Padding(
              padding:  EdgeInsets.only(top:30, right:80),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(right:40),
                    child: InkWell(
                        onTap:(){
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset("assets/back.svg")),
                  ),
                  Text("Forgot Password",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color:Color(0XFF444444),
                    fontFamily: "gilory medium"
                  ),),
                ],
              ),
            ),


            // ******************* PART 1 FINISHED ****************

            // HERE I AM SHOWING EMAIL INSTRUCTIONS : PART 2

            Padding(
              padding:  EdgeInsets.only(top:190, right:30, left:30),
              child: Text("Please ! enter an email or phone number to reset your password. ",
              textAlign: TextAlign.center,
              style:TextStyle(
                fontFamily: "gilory regular",
                fontWeight: FontWeight.w400,
                fontSize: 13.6,
                color:Color(0XFF717171),
              ),),
            ),


            // ******************* PART 2 FINISHED ****************


            // HERE I AM SHOWING EMAIL  : PART 3

            Padding(
              padding:  EdgeInsets.only(right:230, top:20, left:20),
              child: Text("Email or Phone",
              style: TextStyle(
                height:0.1,
                fontSize: 13.8,
                fontWeight: FontWeight.w400,
                fontFamily: "gilory mediyum",
                color:Color(0XFF444444),
              ),),
            ),

            // ******************* PART 3 FINISHED ****************

            //HERE I AM SHOWING TEXT FIELD FOR EMAIL :PART 4

            CustomTextFiled(prefixIcon: "assets/email.svg", userName: "enter email or phone number"),

            // ******************* PART 4 FINISHED ****************


            // HERE I AM SHOWING SEND CODE : PART 5

            Padding(
              padding:  EdgeInsets.only(top:15),
              child: InkWell(
                  onTap:(){
                    Navigator.pushNamed(context, RouteNames.passwordReset);
                  },
                  child: CustomContainer(title: "Send Code")),
            )

            // ******************* PART 5 FINISHED ****************

          ],
        ),
      ),
      
    );
  }
}
