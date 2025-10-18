import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class ForgotPasswordThree extends StatelessWidget {
  const ForgotPasswordThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      // ROOT COLUMN

      body:SafeArea(
        child: Column(
          children: [

            //HERE I AM SHOWING BACK BUTTON AND RESET PASSWORD

            Padding(
              padding:  EdgeInsets.only(top:30, right:80),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(right:20),
                    child: InkWell(
                        onTap:(){
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset("assets/back.svg")),
                  ),
                  Text("Reset Password",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color:Color(0XFF444444),
                        fontFamily: "gilory medium"
                    ),),
                ],
              ),
            ),


            //***************** PART 1 FINISHED **********************

            SizedBox(height:140, ),

            // HERE I AM SHOWING SET A NEW PASSWORD FOR YOUR ACCOUNT : PART 2

            Padding(
              padding:  EdgeInsets.only(right:30, top:40),
              child: Text("Set a new password for your account ",
              style:TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                fontFamily: "gilory regiular",
                color:Colors.black,

              ),),
            ),


            //***************** PART 2 FINISHED **********************


            //HERE I AM SHOWING PASSWORD AND ITS FIELD  : PART 3

            Padding(
              padding:  EdgeInsets.only(top:20, right:250),
              child: Text("Password",
              style:TextStyle(
                height:0.1,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color:Colors.black87,
                fontFamily: "gilory medium",
              )),
            ),


            CustomTextFiled(prefixIcon: "assets/password.svg", userName:"strong password suggested"),


            //***************** PART 3 FINISHED **********************

            //HERE I AM SHOWING CONFIRM PASSWORD AND ITS FIELD : PART 4

            Padding(
              padding:  EdgeInsets.only(top:30, right:184),
              child: Text("Confirm Password",
              style:TextStyle(
                height:0.1,
                fontSize: 13,
                fontFamily: "gilory medium",
                fontWeight: FontWeight.w400,
                color:Colors.black87,
              )),
            ),


            CustomTextFiled(prefixIcon: "assets/password.svg", userName: "confirm password"),


            //***************** PART 4 FINISHED **********************


            // HERE I AM SHOWING SUBMIT CONTAINER : PART  5

            Padding(
              padding:  EdgeInsets.only(top:30),
              child: InkWell(
                  onTap:(){
                    Navigator.pushNamed(context, RouteNames.changePasswordTwo);
                  },
                  child: CustomContainer(title: "Submit")),
            ),
          ],
        ),
      ),
    );
  }
}
