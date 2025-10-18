import 'package:flutter/material.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';


class PasswordReset extends StatelessWidget {
  const PasswordReset({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin:EdgeInsets.symmetric(horizontal: 90),
            width:182,
              height:199,
              child: Image.asset("assets/password reset.png")),


          Text("Password Reset",
          style:TextStyle(
            fontFamily: "gilory regular",
            fontSize: 20,
            color:Color(0XFF444444),
          ),),

          Text("Password reset link has been sent to your \n                registered email account ",
          style:TextStyle(
            fontFamily: "gilory regular",
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color:Color(0XFF444444),
          ),),


          SizedBox(
            height:60,
          ),

          InkWell(
            onTap:(){
              Navigator.pushNamed(context, RouteNames.forgotPasswordTwo);
            },
              child: CustomContainer(title:'Next')),
        ],
      ),
    );
  }
}
